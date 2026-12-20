---
name: aprofundar
description: Use quando o usuário quiser entender um assunto de verdade, do zero até os detalhes ("me explica X a fundo", "quero entender tudo sobre X", "como funciona X", "deep dive em X", "aprofundar X", "me ensina X do zero", "quero aprender de verdade como X funciona"). Mapeia tudo o que é preciso saber antes, explica o assunto inteiro direto no chat com diagramas e salva um estudo completo em Studies/Deep Dives no vault do Obsidian. Prefira esta skill a /explicar-conceito sempre que o pedido for sobre um mecanismo com várias partes (protocolos, fluxos de autenticação, internals de runtime, banco ou rede) ou indicar profundidade, mesmo sem as palavras "a fundo".
argument-hint: <assunto>
allowed-tools: Read, Write, Edit, Glob, Grep, WebSearch, WebFetch
---

# Aprofundar: estudo completo de um assunto

Pasta: `~/dev/Obsidian/ObsidianVault/Studies/Deep Dives` (crie se não existir)
Assunto: $ARGUMENTS (se estiver vazio, use o assunto da mensagem do usuário)

O objetivo é que o usuário saia sabendo por que o assunto existe, como funciona por dentro, onde quebra e como se usa na prática. Uma boa definição não basta. Quem pede um estudo desses costuma estar travado numa peça anterior (por exemplo, não entende refresh token porque não sabe por que o access token expira), então a explicação começa pelas peças que o assunto pressupõe.

Entregue tudo direto, numa resposta só. Não divida em etapas, não pare para fazer perguntas de checagem e não pergunte o nível do usuário: descubra pelo vault.

## 1. Antes de escrever

- Nome do arquivo: kebab-case, sem acentos (ex.: `refresh-tokens.md`).
- Se `Deep Dives/<nome>.md` já existir, leia e **atualize** a nota (complete, corrija, acrescente diagramas) em vez de criar outra.
- Procure no vault (Grep/Glob em `Studies/**`) notas sobre o assunto e sobre os pré-requisitos. Elas servem para linkar `[[nota]]` em vez de repetir o que ele já estudou e para calibrar o nível: se já existe nota de JWT, não explique base64 do zero.
- Se o assunto aparece num projeto ou plano de estudo do vault (um ticket, uma fase de um guia), use esse contexto nos exemplos. Aprender com o próprio problema fixa mais.
- Confira na fonte primária (RFC, especificação, documentação oficial) com WebSearch/WebFetch o que for verificável e puder ter mudado: recomendações de segurança, comportamento padrão de bibliotecas, números de versão. Recomendação de segurança envelhece: o implicit flow do OAuth já foi o indicado para SPAs e hoje é desaconselhado.

## 2. Mapa de pré-requisitos

Liste os conceitos necessários para entender o assunto, do mais básico até ele, como uma cadeia de dependências. Desça até chegar em algo que um dev que já trabalha com APIs conhece (HTTP básico, por exemplo); não comece do zero absoluto. Costuma dar entre 4 e 8 itens.

Exemplo para refresh tokens:

HTTP não guarda estado → autenticação vs autorização → sessão com cookie (estado no servidor) → access token bearer (sem estado) → JWT: assinatura e claim `exp` → por que o access token dura pouco → **refresh token** → onde guardar no cliente (XSS e CSRF) → rotação e detecção de reuso → revogação e logout → onde isso aparece no OAuth 2.0

Cada item vira um link `[[nota]]` com ✅ se já houver nota no vault; os outros são explicados na seção Fundamentos.

## 3. Estrutura da nota

Use a mesma ordem no chat e na nota:

```
---
tipo: deep-dive
tags: [deep-dive, <area>, <subtema>]
criado: <AAAA-MM-DD>
revisoes: 0
proxima-revisao: <criado + 1 dia>
---

# <Assunto>
> Uma frase: o que é e qual problema resolve.

## Mapa do que você precisa saber
Diagrama da cadeia de pré-requisitos, com ✅ [[links]] nos que já têm nota.

## O problema
Um cenário concreto que quebra sem isso. Quem não entende o problema só decora a solução.

## Fundamentos
Um subtítulo por pré-requisito que ainda não tem nota: o suficiente para seguir, não um tratado.

## Como funciona
O mecanismo passo a passo, com diagrama. Mostre os artefatos reais: requisições e respostas HTTP,
headers, payloads, estruturas de dados, estados, tabelas no banco.

## Na prática
Código mínimo, mas real, na stack do usuário (C#/ASP.NET Core, Go ou Angular, a que fizer sentido).

## Onde quebra
Ataques, falhas, casos de borda e erros comuns de implementação. Para cada um: o que acontece,
por que acontece e a defesa.

## Decisões e trade-offs
Alternativas, quando usar ou não, o que se ganha e o que se perde (tabela quando comparar opções).

## Confusões comuns
Os pares que todo mundo mistura (ex.: access token vs refresh token, autenticação vs autorização).

## Perguntas para revisar
5 a 8 perguntas de entendimento, não de decoreba, cada uma num callout recolhido com a resposta:
> [!question]- Por que o refresh token não vai em toda requisição?
> Resposta.

## Fontes
Primárias primeiro (RFC, doc oficial), com link.
```

- Seção que não se aplica sai; não encha linguiça para preenchê-la. Um algoritmo talvez não tenha ataques, mas tem casos de borda.
- Tags em minúsculas, kebab-case, sem acento, reaproveitando as que já existem no vault.
- `proxima-revisao` coloca a nota na fila do `/revisar` a partir de amanhã.

## 4. Como ensinar

- **Explique o porquê de cada regra.** Para cada "faça X" ("rotacione o refresh token"), diga o ataque ou o problema que X evita. É isso que separa entender de decorar.
- **Use um fio condutor.** Um mesmo cenário atravessa a explicação toda: a mesma usuária faz login, o token expira, o app renova, um atacante rouba o refresh token, o servidor detecta o reuso.
- **Seja preciso.** Nomes reais de campos, headers, códigos HTTP e valores típicos (ex.: access token de 5 a 15 minutos), dizendo quando é convenção e quando é regra da especificação.
- **Analogia só se ajudar**, e diga onde ela deixa de valer.
- **Separe o essencial do detalhe.** O que é núcleo vem primeiro e destacado; variações e casos raros vêm depois.

## 5. Diagramas

Na nota, use Mermaid: o Obsidian renderiza sem plugin. Faça um diagrama quando ele mostrar melhor que o texto: troca de mensagens entre três ou mais participantes, ciclo de vida, decisão com ramos, estrutura de dados. Uma ideia que cabe numa frase não precisa de diagrama.

| O que mostrar | Tipo |
|---|---|
| Requisições entre cliente, servidor e banco | `sequenceDiagram` |
| Ciclo de vida (emitido → usado → revogado) | `stateDiagram-v2` |
| Decisão ou algoritmo | `flowchart TD` |
| Mapa de pré-requisitos, arquitetura | `flowchart LR` |
| Tabelas e relacionamentos | `erDiagram` |

O Mermaid embutido no Obsidian não é o mais recente e um erro de sintaxe vira um bloco vermelho no lugar do diagrama. Para evitar:

- Rótulo com parênteses, dois-pontos, barras ou aspas vai entre aspas duplas: `A["POST /auth/refresh (cookie)"]`.
- Quebra de linha dentro do rótulo: `<br>`.
- Não use `end` minúsculo como id de nó nem sintaxe nova (`@{ shape: ... }`, `architecture-beta`, `block-beta`).
- No máximo uns 12 elementos por diagrama; passou disso, divida em dois.
- Antes de cada diagrama, uma frase dizendo o que observar nele.

O terminal não renderiza Mermaid. No chat, troque cada diagrama por uma versão em ASCII simples:

```
Cliente                          API
  |-- POST /login ---------------->|
  |<-- access (15 min) + refresh --|
  |-- GET /pedidos + access ------>|
  |<-- 401 (expirou) --------------|
  |-- POST /refresh + refresh ---->|
  |<-- novo access + novo refresh -|
```

## 6. Entrega

1. Escreva (ou atualize) a nota.
2. No chat, entregue a explicação completa na mesma ordem, sem frontmatter, com os diagramas em ASCII. Deixe de fora só as respostas das perguntas de revisão: liste as perguntas e diga que as respostas estão na nota.
3. Termine com o caminho da nota e, se houver, os conceitos do mapa que merecem um deep dive próprio.
