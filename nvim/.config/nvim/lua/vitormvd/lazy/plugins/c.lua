-- Debug de C/C++ com o gdb (>= 14 fala DAP nativamente: `gdb --interpreter=dap`).
-- A UI (dap-ui) e as teclas F5/F9/F10/F11 vêm do spec do nvim-dap-ui em dotnet.lua.
--
-- Fluxo: <leader>cb compila o arquivo/projeto com -g, F9 marca breakpoint, F5 inicia.
-- <leader>cd faz os dois: compila e, se não houver erro, já inicia o debug.

-- Executável padrão: o nome do arquivo atual sem extensão (main.c -> ./main)
local function default_program()
    local exe = vim.fn.expand("%:p:r")
    if exe == "" then exe = vim.fn.getcwd() .. "/" end
    return exe
end

local function pick_program()
    local path = vim.fn.input("Executável: ", default_program(), "file")
    if path == "" then return require("dap").ABORT end
    return vim.fn.fnamemodify(path, ":p")
end

local function pick_args()
    local args = vim.fn.input("Argumentos: ")
    return vim.split(args, " ", { trimempty = true })
end

-- Se tiver Makefile na raiz, usa `make`; senão compila o arquivo atual sozinho com símbolos de debug
local function set_makeprg(buf)
    if vim.uv.fs_stat(vim.fn.getcwd() .. "/Makefile") then
        vim.bo[buf].makeprg = "make"
    else
        local cc = vim.bo[buf].filetype == "cpp" and "g++" or "gcc"
        vim.bo[buf].makeprg = cc .. " -g -O0 -Wall -Wextra % -o %:r"
    end
end

-- Compila e joga os erros no quickfix. Retorna true se compilou sem erro.
local function build()
    vim.cmd("silent! write")
    vim.cmd("silent make!")
    local items = vim.tbl_filter(function(item) return item.valid == 1 end, vim.fn.getqflist())
    if vim.v.shell_error ~= 0 then
        vim.cmd("copen")
        vim.notify("Compilação falhou (veja o quickfix)", vim.log.levels.ERROR)
        return false
    end
    -- Compilou, mas com warnings: mostra sem bloquear o debug
    if #items > 0 then vim.cmd("copen") else vim.cmd("cclose") end
    vim.notify("Compilado" .. (#items > 0 and (" com " .. #items .. " warning(s)") or ""))
    return true
end

return {
    "mfussenegger/nvim-dap",
    config = function()
        local dap = require("dap")

        dap.adapters.gdb = {
            type = "executable",
            command = "gdb",
            args = { "--interpreter=dap", "--eval-command", "set print pretty on" },
        }

        dap.configurations.c = {
            {
                name = "Launch (gdb)",
                type = "gdb",
                request = "launch",
                program = pick_program,
                cwd = "${workspaceFolder}",
                stopAtBeginningOfMainSubprogram = false,
            },
            {
                name = "Launch com argumentos (gdb)",
                type = "gdb",
                request = "launch",
                program = pick_program,
                args = pick_args,
                cwd = "${workspaceFolder}",
                stopAtBeginningOfMainSubprogram = false,
            },
            {
                name = "Parar no main (gdb)",
                type = "gdb",
                request = "launch",
                program = pick_program,
                cwd = "${workspaceFolder}",
                stopAtBeginningOfMainSubprogram = true,
            },
            {
                name = "Attach em processo rodando (gdb)",
                type = "gdb",
                request = "attach",
                pid = require("dap.utils").pick_process,
                program = pick_program,
                cwd = "${workspaceFolder}",
            },
        }
        dap.configurations.cpp = dap.configurations.c

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("CDebug", { clear = true }),
            pattern = { "c", "cpp" },
            callback = function(args)
                set_makeprg(args.buf)
                local map = function(lhs, rhs, desc)
                    vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = "C: " .. desc })
                end
                map("<leader>cb", build, "Compilar com -g (erros no quickfix)")
                map("<leader>cd", function()
                    if build() then dap.continue() end
                end, "Compilar e debugar")
                map("<leader>cr", function()
                    if build() then
                        vim.cmd("botright split | terminal " .. vim.fn.shellescape(default_program()))
                    end
                end, "Compilar e rodar")
            end,
        })
    end,
}
