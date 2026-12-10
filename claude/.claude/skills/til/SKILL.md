---
name: til
description: Use quando o usuário quiser registrar algo que aprendeu ou um bug que resolveu ("TIL", "aprendi hoje que...", "anota isso", "registra esse bug", "o que eu aprendi hoje?", "salva o aprendizado da sessão"), ou pedir um resumo do período ("resumo da semana", "o que estudei esse mês?"). Mantém um diário de aprendizado no vault de estudos.
argument-hint: [o que aprendeu | semana | mes]
allowed-tools: Read, Write, Edit, Glob, Grep
---

# TIL — diário de aprendizado

Diário: `~/dev/Obsidian/ObsidianVault/Studies/_meta/diario/<AAAA-MM>.md` (um arquivo por mês)
Entrada: $ARGUMENTS

## Modo 1: registrar

**Com conteúdo** ("aprendi que..."): transforme em uma entrada.
**Sem conteúdo** ("o que aprendi hoje?", "salva o aprendizado da sessão"): extraia da conversa atual os aprendizados reais — bugs resolvidos e sua causa, conceitos novos, comandos/ferramentas úteis, decisões de design e o porquê. Mostre a lista proposta e grave (o usuário pode editar depois).

Formato no arquivo do mês (crie com frontmatter `tipo: diario`, `tags: [diario]` se não existir). Adicione sob o cabeçalho do dia (crie se não existir, dias em ordem cronológica):

```
## AAAA-MM-DD

- **<título curto>** #<tag> #<tag>
  <1–3 linhas: o que aprendeu, em palavras próprias>
  ```<lang>
  <snippet mínimo, só se ajudar>
  ```
  Relacionado: [[nota-conceito]]
```

Para **bugs**, use:

```
- 🐛 **<título>** #bug #<tag>
  - Sintoma: <o que se via>
  - Causa raiz: <o porquê de verdade>
  - Correção: <o que mudou>
  - Como evitar: <regra / teste / lint>
```

Regras:
- Tags em minúsculas, kebab-case, sem acento, reaproveitando as que já existem no vault.
- Escreva a lição **geral**, não só o detalhe do projeto ("`range` em Go copia o valor" e não "corrigi a linha 40 do service").
- Procure no vault uma nota de conceito relacionada e linke. Se o aprendizado merecer nota própria e ainda não existir, sugira `/explicar-conceito`.
- Se o bug revelar um padrão de erro do usuário, atualize também `Studies/_meta/erros-recorrentes.md` (formato descrito em `mentor-review`).

## Modo 2: resumo do período

`semana` = últimos 7 dias; `mes` = mês atual (ou o informado). Leia os arquivos do diário do período e, se houver, notas criadas no vault no período (`criado:` no frontmatter) e `~/dev/praticar/progresso.md`.

Responda no chat com:
- Temas estudados (agrupados) e volume aproximado.
- Bugs mais instrutivos.
- Lacunas: temas que apareceram em bugs mas não têm nota, ou notas sem revisão.
- 3 sugestões concretas para o próximo período (ex.: `/revisar ef-core`, `/praticar go concorrencia`, avançar módulo N do plano X).

Salve o resumo no fim do arquivo do mês sob `## Resumo <semana de DD/MM | mês>`.
