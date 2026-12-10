---
name: explorar-repo
description: Use quando o usuário quiser entender um projeto/codebase que não conhece ("me explica esse projeto", "como esse repo funciona?", "por onde começo a ler esse código?", "onboarding nesse repo", "qual a arquitetura disso?", estudar um projeto open source). Gera um mapa do repositório com fluxo principal rastreado, conceitos necessários e ordem de leitura.
argument-hint: [caminho ou url do repo] [pergunta/foco]
allowed-tools: Read, Glob, Grep, Write, Bash(git log:*), Bash(git shortlog:*), Bash(ls:*), Bash(tree:*)
---

# Explorar repositório

Alvo: $ARGUMENTS (se vazio, o diretório atual). Se for uma URL, peça permissão para clonar em `~/dev/estudo-repos/<nome>`.

## Investigação

1. **Stack e como rodar**: leia manifests (`package.json`, `go.mod`, `*.csproj`/`*.sln`, `Cargo.toml`, `pyproject.toml`, `Makefile`, `Dockerfile`, `docker-compose*`, CI em `.github/workflows`). Descubra comandos de build, run e teste — o CI é a fonte mais confiável.
2. **Mapa de diretórios**: o papel de cada pasta de primeiro/segundo nível (ignore vendor, build, node_modules).
3. **Pontos de entrada**: `main`, `Program.cs`, rotas/handlers, CLI commands, consumers de fila.
4. **Rastrear um fluxo real de ponta a ponta**: escolha a funcionalidade mais central (ou a que o usuário pediu) e siga do ponto de entrada até a persistência/saída, com `arquivo:linha` em cada passo. Este é o item mais valioso — faça com cuidado, lendo o código, não adivinhando pelo nome.
5. **Abstrações e padrões**: as 3–6 abstrações principais (interfaces, tipos de domínio, camadas) e padrões usados (DI, repository, CQRS, middleware, event sourcing...).
6. **Glossário do domínio**: termos de negócio que aparecem no código e o que significam.
7. **História**: `git log --oneline -20` e `git shortlog -sn | head` para ver o que está mudando e quem mantém (só se for repo git).

Para repositórios grandes, use o agente Explore para varrer, mas leia você mesmo os arquivos do fluxo principal.

## Ligação com os estudos

- Liste os **conceitos que o usuário precisa saber** para entender o código. Verifique no vault (`~/dev/Obsidian/ObsidianVault/Studies`) quais já têm nota e linke `[[nota]]`; para os que faltam, sugira `/explicar-conceito`.
- Proponha **3 tarefas pequenas** para aprender mexendo (ex.: adicionar um campo ponta a ponta, escrever um teste para função X, corrigir uma issue `good first issue`).

## Saída

Salve em `~/dev/Obsidian/ObsidianVault/Studies/_meta/repos/<nome-do-repo>.md`:

```
---
tipo: repo
tags: [repo, <linguagem>, <framework>]
repo: <caminho ou url>
criado: <AAAA-MM-DD>
---

# <nome do repo>
> O que o projeto faz, em uma frase

## Stack e comandos (build / run / test)
## Mapa de diretórios
## Pontos de entrada
## Fluxo principal: <nome do fluxo>   (passos numerados com arquivo:linha)
## Abstrações e padrões
## Glossário do domínio
## Conceitos para estudar
## Ordem de leitura sugerida
## Tarefas para aprender mexendo
## Dúvidas em aberto
```

Se já existir, atualize. No chat: resumo de 5–8 linhas, o fluxo principal resumido e o caminho do arquivo. Não crie arquivos dentro do repositório explorado.
