# todo function
# This function recursively searches for the string TODO from the current directory.
# The match is case-insensitive (todo, Todo, TODO all match).
#
# Usages:
# todo
#   Shows every TODO grep finds in any file under the current directory.
# todo <extension>
#   <extension> restricts the search to *.<extension> files.
#   For instance: `todo py` searches only in .py files.
# todo <extension> <comment_char>
#   <extension> works as above. <comment_char> is the character used to mark
#   comments in the file, so the pattern matches: anything + <comment_char>
#   + (optional space/tab) + TODO. Python uses `#`, so `todo py #` matches
#   both `#TODO` and `# TODO`.
todo() {
    find . -type f -name "*${1:+.$1}" -exec grep -Hin ".*${2:+$2[[:blank:]]*}TODO.*" {} + | awk -F: '{print $1 " - Line:" $2}'
}

# replaceAllInDirectory function
# Recursively replaces <pattern> with <replacement> in every text file under
# the current directory. It first shows a git-style diff of every change and
# asks for confirmation before editing the files in place.
#
# Usage:
#   replaceAllInDirectory [-g] [-y] [-E] [--] <pattern> <replacement> [extension]
#
# Arguments:
#   <pattern>      Text to search for. Literal by default; a regex with -E.
#   <replacement>  Text that replaces each match.
#   [extension]    Optional. Restricts the search to *.<extension> files.
#                  Without it, every text file is considered.
#
# Options (must come before the arguments):
#   -g  Global: replaces every match of each line, not only the first one.
#   -y  Yes: applies the changes without asking for confirmation.
#   -E  Regex: <pattern> is an extended regex (ERE), the same syntax as
#       grep -E and sed -E.
#   --  End of options, for a pattern that starts with '-'.
#
# Behavior:
#   - Skips the directories .git, node_modules, bin, obj, dist and .venv.
#   - Skips binary files (grep -I), so they are never corrupted.
#   - Only files that contain <pattern> are shown and edited.
#   - What the preview shows is exactly what gets written: sed runs once per
#     file, into a temporary file that is copied over the original.
#   - Answering anything other than y/Y cancels without changing any file.
#   - Temporary files are removed on success, cancel, error and Ctrl+C.
#
# Pattern and replacement notes:
#   - Quote arguments that contain spaces: "return 0", not return 0.
#   - Default (literal): every character is matched as typed, including
#     . * [ ] ^ $ \ / | and &. Nothing needs escaping.
#   - With -E: . * + ? | ( ) [ ] { } ^ $ \ are regex metacharacters, and in
#     <replacement> & means "the matched text" and \1..\9 the captured groups.
#   - '/' and '|' never need escaping: the sed delimiter is \001 (Ctrl-A).
#
# Return status:
#   0  Changes applied, or no file contains <pattern>.
#   1  Wrong usage, invalid expression, user canceled, or a file could not
#      be written.
#
# Examples:
#   replaceAllInDirectory foo bar                  # first 'foo' of each line, any file
#   replaceAllInDirectory -g foo bar cs            # every 'foo', only in .cs files
#   replaceAllInDirectory -y "obj.Get(x)" "obj.Fetch(x)" cs
#   replaceAllInDirectory -E "return +0" "exit 1" c
#   replaceAllInDirectory -E -g "(Foo|Bar)Service" "\1Handler" cs
replaceAllInDirectory()
{
    # Parse -g, -y and -E; -D removes them from $@, so $1 is always the
    # pattern. Each array holds the flag if it was passed, or stays empty.
    local -a global yes regex
    zparseopts -D g=global y=yes E=regex

    if (($# < 2)); then
        echo "usage: replaceAllInDirectory [-g] [-y] [-E] [--] <pattern> <replacement> [extension]" >&2
        return 1
    fi

    local pattern=$1 replacement=$2 ext=$3

    # sed delimiter: \001 (Ctrl-A) can't be typed in an argument, so '/' and
    # '|' never need escaping, and with -E '|' works as alternation, exactly
    # as in grep -E.
    local d=$'\001'

    # Regex mode (-E): grep -E and sed -E get the arguments untouched.
    # Literal mode (default): grep -F, and sed (BRE) gets the arguments with
    # its special characters escaped:
    #   pattern:     [ ] \ . * ^ $
    #   replacement: \ &            (& means "the matched text")
    local grep_mode=-E
    local -a sed_mode=(-E)
    local pattern_sed=$pattern replacement_sed=$replacement
    if (( ! ${#regex} )); then
        grep_mode=-F
        sed_mode=()
        pattern_sed=$(printf '%s' "$pattern" | sed 's/[][\.*^$]/\\&/g')
        replacement_sed=$(printf '%s' "$replacement" | sed 's/[\&]/\\&/g')
    fi

    # sed expression: s<d>pattern<d>replacement<d>flags
    # ${global:+g} adds the g flag only when -g was passed.
    local expr="s${d}${pattern_sed}${d}${replacement_sed}${d}${global:+g}"

    # Validate the expression on empty input before touching any file;
    # otherwise a broken expression would show a fake diff (all lines removed).
    # print -r prints backslashes as they are (echo would interpret them).
    if ! sed $sed_mode "$expr" </dev/null >/dev/null; then
        print -r -- "Invalid expression: ${expr//$d//}" >&2
        return 1
    fi

    # Files to change, one per array item (${(f)...} splits on newlines, so
    # names with spaces stay intact).
    #   -prune      does not descend into the directories listed in skip
    #   -o          "otherwise": regular files matching the extension
    #   grep -lI    prints only the names of non-binary files with a match
    local -a skip=(.git node_modules bin obj dist .venv)
    local -a prune=()
    local dir
    for dir in $skip; do
        prune+=(-o -name "$dir")
    done

    local -a files=(${(f)"$(find . -type d \( ${prune[2,-1]} \) -prune \
        -o -type f -name "*${ext:+.$ext}" -exec grep -lI $grep_mode -- "$pattern" {} +)"})

    if (( ${#files} == 0 )); then
        print -r -- "No occurrences of '$pattern'."
        return 0
    fi

    local f
    local -A new        # original file -> its temporary file
    local -a failed

    # { ... } always { ... }: the always block runs however the first block
    # ends (normally, return, error or ctrl+c), so temp files never leak.
    {
        # 1) preview: sed's output (no -i) goes to a temp file, and diff
        #    compares it with the original. --label makes the header read
        #    a/<file> b/<file> like git instead of the temp file's path.
        for f in $files; do
            new[$f]=$(mktemp)
            sed $sed_mode "$expr" "$f" > "${new[$f]}"
            diff -u3 --color=auto --label "a/${f#./}" --label "b/${f#./}" "$f" "${new[$f]}"
        done

        # 2) Confirm, unless -y was passed. read -q reads a single key and
        #    only succeeds on y/Y, so any other key (or no terminal) cancels.
        if (( ! ${#yes} )); then
            if ! read -q "?Apply to ${#files} file(s)? [y/N] "; then
                echo "\nCanceled."
                return 1
            fi
            echo
        fi

        # 3) Apply: copy each previewed result over its original. 'cat >'
        #    keeps the original's permissions and owner (mv would not).
        for f in $files; do
            cat "${new[$f]}" > "$f" || failed+=("$f")
        done
    } always {
        rm -f ${(v)new}
    }

    if (( ${#failed} )); then
        echo "Failed to change ${#failed} file(s):" >&2
        printf '  %s\n' $failed >&2
        return 1
    fi

    echo "Changed ${#files} file(s)."
}
