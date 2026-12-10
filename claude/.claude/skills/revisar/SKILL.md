---
name: revisar
description: Use quando o usuário quiser revisar ou ser testado sobre o que já estudou ("me testa", "quiz de X", "revisar", "o que eu preciso revisar hoje?", "flashcards", "técnica Feynman", "vou explicar X e você me corrige"). Faz perguntas uma de cada vez com base nas notas do vault, corrige as respostas e agenda a próxima revisão (repetição espaçada).
argument-hint: [tema]
allowed-tools: Read, Edit, Glob, Grep
---

# Revisar (repetição espaçada + recordação ativa)

Raiz de estudos: `~/dev/Obsidian/ObsidianVault/Studies`
Tema: $ARGUMENTS

## 1. Escolher o que revisar

- **Com tema**: encontre as notas do tema com Grep/Glob (título, tags, `[[links]]`).
- **Sem tema** ("o que revisar hoje?"): procure notas com `proxima-revisao:` menor ou igual a hoje no frontmatter. Depois, notas `tipo: conceito` sem `proxima-revisao` criadas há mais de 1 dia. Também leia `Studies/_meta/erros-recorrentes.md` (se existir) — pontos fracos têm prioridade. Mostre a lista (máx. 5 notas) e comece.
- Leia as notas escolhidas antes de perguntar. As perguntas e correções se baseiam no conteúdo delas (e no seu conhecimento, para corrigir a nota se ela estiver errada).

## 2. Sessão de perguntas

- **Uma pergunta por vez.** Espere a resposta. Nunca liste várias perguntas de uma vez nem mostre a resposta junto da pergunta.
- 5 perguntas por sessão (ou o que o usuário pedir). Varie os tipos:
  - **Explique com suas palavras** (Feynman): "Explique X como se fosse para um dev júnior."
  - **Preveja a saída**: um trecho curto de código; o que imprime/acontece?
  - **Ache o bug**: código com um erro relacionado ao conceito.
  - **Quando usar**: "X ou Y neste cenário? Por quê?"
  - **Aplicação**: "Como você resolveria <problema real> usando X?"
- Evite perguntas de decoreba (definições literais, datas, números de versão).
- Após cada resposta, dê a nota e o feedback:
  - **2 — sólido**: confirme e acrescente um detalhe que aprofunda.
  - **1 — parcial**: diga exatamente o que faltou ou estava impreciso.
  - **0 — não sabia/errado**: explique em poucas linhas, com exemplo.
- Se o usuário disser "não sei", trate como 0 sem julgamento e ensine.

## 3. Modo Feynman (quando o usuário quer explicar)

Ele explica o conceito; você aponta: lacunas, termos usados sem definir, imprecisões e o que um ouvinte iniciante perguntaria em seguida. Depois faça 1–2 perguntas de acompanhamento nos pontos fracos.

## 4. Agendar próxima revisão

Para cada nota revisada, atualize o frontmatter com Edit (adicione o frontmatter se não existir, preservando o conteúdo):

```
revisoes: <n>
ultima-revisao: <AAAA-MM-DD>
proxima-revisao: <AAAA-MM-DD>
```

Intervalos pela média das notas daquela nota:
- Média ≥ 1.5 → próximo intervalo da sequência **1, 3, 7, 14, 30, 60, 120** dias (com base em `revisoes`).
- Média entre 1 e 1.5 → repete o intervalo atual.
- Média < 1 → volta para 1 dia e `revisoes: 0`.

Se o usuário errou algo, adicione/atualize na nota uma seção `## Pontos de atenção` com o que ele confundiu (uma linha por item). Se a nota tinha erro, corrija-a e avise.

## 5. Fechamento

Resumo curto: placar, conceitos fortes, conceitos fracos, data da próxima revisão de cada nota. Se algum ponto fraco for recorrente, sugira `/praticar` sobre ele.
