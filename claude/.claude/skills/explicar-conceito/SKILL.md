---
name: explicar-conceito
description: Use sempre que o usuário pedir a explicação rápida de um conceito, termo ou tecnologia ("o que é X", "o que significa X", "explica X", "qual a diferença entre X e Y"). Responde no chat e salva uma explicação detalhada em Markdown na pasta de estudos, organizada por assunto. Se o usuário quiser entender a fundo, tudo sobre o assunto ou como um mecanismo funciona por dentro, use /aprofundar.
argument-hint: <conceito>
allowed-tools: Read, Write, Glob
---

# Explicar conceito e salvar

Raiz de estudos: `~/dev/Obsidian/ObsidianVault/Studies`

Conceito pedido: $ARGUMENTS (se estiver vazio, use o conceito da mensagem do usuário)

## Organização das pastas

As pastas seguem **um único critério: o assunto/tecnologia**. O tipo da nota (conceito) e a fonte ficam no frontmatter/tags, nunca na pasta.

- Pastas de assunto atuais (ex.): `Dotnet/CSharp`, `Dotnet/ASP.NET Core`, `Dotnet/EF Core`, `Dotnet/Runtime`, `C`, `Linux`, `Infra`, `Docker`, `Git`, `System Design`, `AI`.
- **Não use** para notas novas: `Faculdade/`, `Renato Augusto/`, `Dotnet Tips/` (organizadas por fonte/curso) nem `Images/`.
- Profundidade máxima: 2 níveis abaixo de `Studies` (ex.: `Dotnet/EF Core`).

## Passos

1. Gere um nome de arquivo em kebab-case, sem acentos (ex.: `injecao-de-dependencia.md`).
2. Use Glob em `Studies/**/<nome>.md` para ver se o arquivo já existe em qualquer pasta. Se existir, leia-o e **complemente** o conteúdo no mesmo lugar em vez de sobrescrever ou duplicar.
3. Escolha a pasta de destino:
   - Liste as pastas existentes com Glob (`Studies/*/` e `Studies/*/*/`) e escolha a **mais específica** que se encaixa no assunto.
   - Pode criar uma subpasta nova **só** dentro de uma área que já existe e só se o assunto claramente for um subtema dela (ex.: `Dotnet/Blazor`). Use o mesmo padrão de nome das irmãs.
   - Não crie áreas novas na raiz de `Studies`. Se nada se encaixar, salve em `Studies/_inbox/` e avise o usuário para ele decidir onde fica.
4. Escreva o arquivo com esta estrutura:

   ```
   ---
   tipo: conceito
   tags: [conceito, <area>, <subtema>, ...]
   criado: <AAAA-MM-DD>
   ---

   # <Conceito>
   > Resumo em uma frase

   ## O que é
   ## Por que existe / que problema resolve
   ## Como funciona (com detalhes)
   ## Exemplo prático (com código, se fizer sentido)
   ## Erros comuns e confusões frequentes
   ## Conceitos relacionados (links [[outro-conceito]])
   ## Fontes / para aprofundar

   Criado em: <data>
   ```

   - Tags em minúsculas, kebab-case, sem acento (ex.: `dotnet`, `aspnet-core`, `ef-core`, `csharp`). Reaproveite tags que já aparecem em notas vizinhas da mesma pasta.
   - Links `[[...]]` usam só o nome do arquivo (sem caminho). O Obsidian resolve independente da pasta.
   - Ao complementar um arquivo antigo sem frontmatter, adicione o frontmatter.

5. No chat, responda com uma explicação **curta** (até 3 parágrafos) e informe o caminho do arquivo salvo.
