#!/usr/bin/env zsh
# Tests for replaceAllInDirectory.
#
# Run:  zsh ~/scripts/tests/replaceAllInDirectory.test.zsh
#
# Each test runs in a fresh temporary directory, so no real file is touched.
# Only non-interactive paths are tested here (-y, cancel without a terminal,
# -p without a terminal). The pager and the y/n prompts need a real terminal:
# check them by hand.

emulate -L zsh

# Load the function from the functions directory next to this tests directory.
local fn_dir=${0:A:h:h}/functions
fpath=($fn_dir $fpath)
autoload -Uz replaceAllInDirectory

local -i passed=0 failed=0
local root=$(mktemp -d)
trap 'rm -rf -- "$root"' EXIT

# check <name> <expected> <actual>
check() {
    if [[ $2 == $3 ]]; then
        (( passed++ ))
        print -r -- "ok    $1"
    else
        (( failed++ ))
        print -r -- "FAIL  $1"
        print -r -- "      expected: ${(q+)2}"
        print -r -- "      actual:   ${(q+)3}"
    fi
}

# fresh <name>: creates and enters an empty directory for one test
fresh() {
    cd "$root" && mkdir -p -- "$1" && cd -- "$1"
}

rai() { replaceAllInDirectory "$@" </dev/null >/dev/null 2>&1; }

local tmp_before=$(ls /tmp | grep -c '^tmp\.')

# --- usage and validation -------------------------------------------------

fresh usage
rai x; check "no arguments returns 1" 1 $?
rai -y -p a b; check "-y with -p returns 1" 1 $?

fresh empty
print -r -- foo > a.c
rai -y "" X c; check "empty pattern returns 1" 1 $?
check "empty pattern keeps the file" foo "$(<a.c)"

fresh invalid
print -r -- foo > a.c
rai -E -y "a(" x c; check "invalid regex returns 1" 1 $?
check "invalid regex keeps the file" foo "$(<a.c)"

fresh none
print -r -- foo > a.c
rai -y zzz x c; check "no occurrence returns 0" 0 $?

fresh same
print -r -- foo > a.c
rai -y foo foo c; check "replacement equal to pattern returns 0" 0 $?

# --- literal mode (default) ----------------------------------------------

fresh first
print -r -- "foo foo" > a.c
rai -y foo bar c
check "only the first match per line" "bar foo" "$(<a.c)"

fresh global
print -r -- "foo foo" > a.c
rai -g -y foo bar c
check "-g replaces every match" "bar bar" "$(<a.c)"

fresh literal
print -r -- 'obj.Get(x)*2' > a.c
rai -y 'obj.Get(x)*2' 'a&b\c|d' c
check "metacharacters are literal" 'a&b\c|d' "$(<a.c)"

fresh dot
print -r -- "axb a.b" > a.c
rai -g -y a.b Q c
check "a dot only matches a dot" "axb Q" "$(<a.c)"

fresh slash
print -r -- "src/app" > a.c
rai -y src/app lib/core c
check "slashes need no escaping" "lib/core" "$(<a.c)"

fresh dash
print -r -- "-g flag" > a.c
rai -y -- -g G c
check "-- allows a pattern starting with -" "G flag" "$(<a.c)"

fresh icase
print -r -- "Foo FOO foo" > a.c
rai -i -g -y foo bar c
check "-i ignores case" "bar bar bar" "$(<a.c)"

# --- regex mode (-E) -------------------------------------------------------

fresh regex
print -r -- "return 0;" > a.c
print -r -- "return   0;" >> a.c
rai -E -g -y "return +0" "exit 1" c
check "-E: + quantifier" $'exit 1;\nexit 1;' "$(<a.c)"

fresh groups
print -r -- "FooService BarService" > a.c
rai -E -g -y "(Foo|Bar)Service" '\1Handler' c
check "-E: alternation and groups" "FooHandler BarHandler" "$(<a.c)"

# --- which files ---------------------------------------------------------

fresh exts
print -r -- foo > a.cs; print -r -- foo > b.csproj; print -r -- foo > c.txt
rai -y foo bar cs,csproj
check "several extensions" "bar bar foo" "$(<a.cs) $(<b.csproj) $(<c.txt)"

fresh spaces
print -r -- foo > "b c.c"
rai -y foo bar c
check "file name with spaces" bar "$(<'b c.c')"

fresh newline
print -r -- foo > $'a\nb.c'
rai -y foo bar c
check "file name with a newline" bar "$(<$'a\nb.c')"

fresh dashgit
git init -q .
print -r -- foo > ./-x.c
git add -A
rai -y foo bar c
check "git: file name starting with -" bar "$(<./-x.c)"

fresh dashplain
print -r -- foo > ./-x.c
rai -y foo bar c
check "file name starting with - (no git)" bar "$(<./-x.c)"

fresh kshopts
print -r -- foo > a.c
( setopt ksh_arrays sh_word_split; rai -y foo bar c )
check "caller's shell options don't leak in" bar "$(<a.c)"

fresh skip
mkdir -p bin obj dist node_modules .venv src
for x in bin obj dist node_modules .venv src; do print -r -- foo > $x/a.c; done
printf 'foo\0\1' > src/img.c
rai -y foo bar c
check "skipped dirs outside git" "foo foo foo foo foo bar" \
    "$(<bin/a.c) $(<obj/a.c) $(<dist/a.c) $(<node_modules/a.c) $(<.venv/a.c) $(<src/a.c)"
check "binary file untouched" "$(printf 'foo\0\1' | od -c)" "$(od -c < src/img.c)"

fresh gitrepo
git init -q .
print -r -- "ignored.c" > .gitignore
print -r -- foo > tracked.c; print -r -- foo > ignored.c; print -r -- foo > untracked.c
git add tracked.c .gitignore
rai -y foo bar c
check "git: .gitignore respected" "bar foo bar" "$(<tracked.c) $(<ignored.c) $(<untracked.c)"

# --- safety ----------------------------------------------------------------

fresh cancel
print -r -- foo > a.c
replaceAllInDirectory foo bar c </dev/null >/dev/null 2>&1
check "no terminal: cancel returns 1" 1 $?
check "cancel keeps the file" foo "$(<a.c)"

fresh perfile
print -r -- foo > a.c
replaceAllInDirectory -p foo bar c </dev/null >/dev/null 2>&1
check "-p without terminal applies nothing" "1 foo" "$? $(<a.c)"

fresh perms
print -r -- foo > a.c; chmod 640 a.c
rai -y foo bar c
check "permissions kept" 640 "$(stat -c %a a.c)"

fresh readonly
print -r -- foo > a.c; chmod 444 a.c
rai -y foo bar c; check "unwritable file returns 1" 1 $?
chmod 644 a.c

fresh leaks
print -r -- foo > a.c
rai -y foo bar c
check "no variable leaks" "" "$(typeset -m 'pattern_sed|dir|exts|candidates' 2>/dev/null)"

check "no temp files left" "$tmp_before" "$(ls /tmp | grep -c '^tmp\.')"

print
print -r -- "$passed passed, $failed failed"
(( failed == 0 ))
