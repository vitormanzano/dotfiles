---
name: explicar-conceito
description: Use sempre que o usuário pedir a explicação de um conceito, termo ou tecnologia ("o que é X", "o que significa X", "explica X", "como funciona X", "qual a diferença entre X e Y"). Responde no chat e salva uma explicação detalhada em Markdown na pasta de estudos.
argument-hint: <conceito>
allowed-tools: Read, Write, Glob
---

# Explicar conceito e salvar

Pasta de destino: `~/dev/Obsidian/ObsidianVault/Studies/conceitos`  ← troque pelo diretório que quiser

Conceito pedido: $ARGUMENTS (se estiver vazio, use o conceito da mensagem do usuário)

## Passos

1. Gere um nome de arquivo em kebab-case, sem acentos (ex.: `injecao-de-dependencia.md`).
2. Use Glob para ver se o arquivo já existe. Se existir, leia-o e **complemente** o conteúdo em vez de sobrescrever.
3. Escreva o arquivo com esta estrutura:

   # <Conceito>
   > Resumo em uma frase

   ## O que é
   ## Por que existe / que problema resolve
   ## Como funciona (com detalhes)
   ## Exemplo prático (com código, se fizer sentido)
   ## Erros comuns e confusões frequentes
   ## Conceitos relacionados (links [[outro-conceito]])
   ## Fontes / para aprofundar

   Rodapé: `Criado em: <data>`

4. No chat, responda com uma explicação **curta** (até 3 parágrafos) e informe o caminho do arquivo salvo.
