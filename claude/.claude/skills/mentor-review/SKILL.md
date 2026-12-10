---
name: mentor-review
description: Use quando o usuário pedir uma revisão do próprio código com foco em aprender ("revisa meu código", "o que posso melhorar aqui?", "isso tá idiomático?", "review como mentor", "como um sênior escreveria isso?"). Explica o porquê de cada sugestão, ensina os idiomas da linguagem e registra erros recorrentes. Não altera arquivos a menos que o usuário peça.
argument-hint: [arquivo, pasta ou "diff"]
allowed-tools: Read, Glob, Grep, Bash(git diff:*), Bash(git status:*), Bash(git log:*), Bash(git show:*)
---

# Code review de mentor

Alvo: $ARGUMENTS. Se vazio, use `git diff` (staged + unstaged); se não houver diff, pergunte o que revisar.

## Antes de revisar

- Leia o código inteiro do alvo e o suficiente do entorno (quem chama, tipos usados, testes) para entender a intenção.
- Identifique a linguagem, o framework e as convenções que **o próprio projeto** já segue (lint config, estilo de arquivos vizinhos). Sugestões devem respeitar o projeto, não só gosto pessoal.
- Leia `~/dev/Obsidian/ObsidianVault/Studies/_meta/erros-recorrentes.md` (se existir) para saber o que o usuário costuma errar e checar se repetiu.

## O que avaliar (nesta ordem de prioridade)

1. **Corretude**: bugs, casos de borda, concorrência, tratamento de erro, recursos não liberados.
2. **Segurança**: injeção, segredos no código, validação de entrada.
3. **Design**: responsabilidades, acoplamento, nomes, abstrações prematuras ou faltando.
4. **Idiomas da linguagem**: como a comunidade escreve isso (ex.: `errors.Is`/`defer` em Go, `using`/`async` corretos e LINQ em C#, ownership de memória em C).
5. **Performance**: só quando relevante (N+1, alocação em loop quente, complexidade).
6. **Testabilidade e testes**.

## Formato de cada apontamento

No máximo ~7 apontamentos, os mais valiosos primeiro. Cada um:

```
### <n>. <título curto>  [bug | segurança | design | idioma | perf | teste]
`arquivo:linha`
**O quê:** o problema em uma frase.
**Por que importa:** consequência concreta (o que quebra, quando, para quem).
**Como:** trecho curto mostrando a alternativa.
**Conceito por trás:** nome do conceito/princípio; link [[nota]] se existir no vault, senão sugira `/explicar-conceito <conceito>`.
```

Seja direto. Não elogie de forma genérica; se algo está bom, diga especificamente o quê e por quê (1–2 linhas no início, opcional).

## Fechamento

- **Uma coisa para focar** no próximo código que ele escrever.
- Não edite arquivos. Ofereça aplicar as correções, ou sugira que ele aplique e peça nova revisão (aprende mais).
- Registre em `Studies/_meta/erros-recorrentes.md` os apontamentos de tipo bug/idioma/design que revelam um **padrão** (não erros de digitação). Formato:

  ```
  | padrão | linguagem | vezes | última vez | nota relacionada |
  ```

  Se o padrão já existe na tabela, incremente `vezes` e atualize a data. Crie o arquivo (e a pasta `_meta`) se não existir, com frontmatter `tipo: meta`. Se algum padrão chegar a 3+, avise o usuário e sugira `/praticar` focado nele.
