---
name: plano-de-estudo
description: Use quando o usuário quiser aprender uma tecnologia, linguagem ou área nova e precisar de um caminho ("quero aprender X", "por onde começo em X", "roadmap de X", "monta um plano de estudo", "como estudar X"). Também use para atualizar o progresso de um plano existente ("terminei o módulo 2 de X"). Gera um plano em módulos, com projeto prático, e salva no vault de estudos.
argument-hint: <tecnologia> [objetivo]
allowed-tools: Read, Write, Edit, Glob, Grep
---

# Plano de estudo

Raiz de estudos: `~/dev/Obsidian/ObsidianVault/Studies`
Pedido: $ARGUMENTS (se vazio, use a mensagem do usuário)

## 1. Entender o ponto de partida (sem interrogatório)

- Use Grep/Glob no vault para ver o que o usuário **já estudou** do assunto e de pré-requisitos (títulos, tags, notas `tipo: conceito`). Isso define o nível dele melhor que perguntar.
- Se já existir `plano-<tecnologia>.md` em qualquer pasta, leia e **atualize** em vez de criar outro (marque módulos concluídos, ajuste os próximos).
- Só pergunte se for essencial e não der para inferir: objetivo (emprego, projeto específico, curiosidade) e horas por semana. Uma pergunta só, com as opções. Se o usuário já disse, não pergunte.

## 2. Montar o plano

Princípios:
- **Projeto guiando o estudo**: todo módulo termina em algo que roda. Teoria só o suficiente para o próximo passo.
- **Pré-requisitos explícitos**: liste o que precisa saber antes e marque com ✅ o que já existe no vault (com link `[[nota]]`).
- **Fontes primárias primeiro**: documentação oficial, especificação, livro de referência. Vídeo/curso só como complemento.
- **Critério de pronto verificável**: "consigo X sem consultar" — nunca "entendi X".
- 4 a 8 módulos. Cada módulo cabe em 1–2 semanas no ritmo informado.

## 3. Salvar

Arquivo: `Studies/<Area>/plano-<tecnologia>.md` (kebab-case, sem acento). Escolha a pasta como em `explicar-conceito`: a área mais específica que já existe; se nenhuma servir, `Studies/_inbox/` e avise.

```
---
tipo: plano
tags: [plano, <area>, <tecnologia>]
criado: <AAAA-MM-DD>
objetivo: <objetivo em uma linha>
ritmo: <horas/semana>
status: em-andamento
---

# Plano: <Tecnologia>
> Objetivo em uma frase

## Pré-requisitos
- [x] [[nota-existente]]
- [ ] Conceito que falta (sugestão: `/explicar-conceito <conceito>`)

## Projeto guia
<Descrição de um projeto real e pequeno que cresce a cada módulo. Ex.: "API de encurtador de links" que ganha banco, auth, cache, deploy.>

## Módulos

### Módulo 1 — <nome>
- **Conceitos:** a, b, c
- **Ler:** <fonte oficial, seção específica>
- **Praticar:** `/praticar <tecnologia> <tema>`
- **Entrega no projeto:** <o que o projeto ganha>
- **Pronto quando:** <critério verificável>
- [ ] concluído

### Módulo 2 — ...

## Armadilhas comuns para quem vem de <stack que o usuário já domina>
## Depois deste plano (próximos passos)
## Log de progresso
- <AAAA-MM-DD>: plano criado
```

## 4. Atualizar progresso

Quando o usuário disser que terminou um módulo: marque `[x]`, adicione linha no "Log de progresso", e antes de liberar o próximo, faça 2–3 perguntas rápidas sobre o módulo (como em `revisar`). Se ele errar algo central, sugira revisar antes de avançar. Ao concluir todos, mude `status: concluido`.

## 5. Resposta no chat

Curta: visão geral dos módulos em uma lista, o projeto guia em uma frase, o primeiro passo concreto para hoje e o caminho do arquivo salvo.
