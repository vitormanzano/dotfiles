-- Diagnósticos no estilo Rider:
--  * erros aparecem na hora, inclusive enquanto digita (update_in_insert)
--  * mensagem no fim da linha sempre visível
--  * sem ícones no gutter; detalhes no float (gl / <leader>e), como o tooltip do Rider
vim.diagnostic.config({
    virtual_text = { spacing = 4, prefix = "●" },
    underline = true,
    signs = false,
    update_in_insert = true,
    severity_sort = true,
    float = {
        border = "rounded",
        source = true,
    },
    jump = {
        on_jump = function(_, bufnr)
            vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
        end,
    },
})

vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float)
vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end)
vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end)

-- Sublinhado ondulado na cor do diagnóstico do tema atual (funciona com qualquer colorscheme).
-- Dentro do herdr o TERM é xterm-256color, sem suporte a undercurl/cor de sublinhado: o nvim cai
-- para um sublinhado simples na cor do texto. A mensagem no fim da linha é que garante a visibilidade.
local function set_diagnostic_hl()
    for _, sev in ipairs({ "Error", "Warn", "Info", "Hint" }) do
        local color = vim.api.nvim_get_hl(0, { name = "Diagnostic" .. sev, link = false }).fg
        vim.api.nvim_set_hl(0, "DiagnosticUnderline" .. sev, { undercurl = true, sp = color })
    end
end

vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("DiagnosticsRiderStyle", { clear = true }),
    callback = set_diagnostic_hl,
})
set_diagnostic_hl()

return {
    {
        "folke/trouble.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        cmd = "Trouble",
        keys = {
            { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>" },
        },
        opts = {},
    },
}
