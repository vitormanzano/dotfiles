-- Indentação de continuação igual ao Visual Studio/Rider (1 nível = 4 espaços).
-- O cindent usa por padrão 2 × shiftwidth (8) dentro de parênteses abertos.
--   +1s  linha de continuação (ternário, cadeia de LINQ): +4
--   (1s  dentro de parêntese aberto (argumentos quebrados em linhas): +4
--   m1   ")" sozinho na linha alinha com o início da linha que abriu o "("
vim.opt_local.cinoptions:append({ "+1s", "(1s", "m1" })
