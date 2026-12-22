# Instruções globais

## Plano de carreira e estudos

Tenho um plano de carreira e estudos no meu vault do Obsidian. Ele liga um roadmap de arquitetura a um projeto prático (ActionIn).

| O quê | Onde |
|---|---|
| Plano (13 seções, ~1100 linhas) | `~/dev/Obsidian/ObsidianVault/Studies/GUIA/plano-carreira-arquiteto.md` |
| Guia de uso do plano | `~/dev/Obsidian/ObsidianVault/Studies/GUIA/como-usar-o-plano-de-carreira.md` |
| Projeto prático | `~/dev/ActionIn` (roadmap em `docs/ROADMAP/`: `Readme.md`, `Learning.md`, `Phases/Phase N.md`) |
| Mapa de arquitetura | `~/.claude/ROADMAP-ARQ.md`. Cada item dele tem ticket e momento na seção 3 do plano |

Quando eu perguntar sobre o plano, carreira, o que estudar, qual ticket fazer, certificações, livros, entrevistas ou busca de vaga:

1. **Leia o plano antes de responder.** Não leia o arquivo inteiro: liste os cabeçalhos (`grep -nE '^#{2,4} '`) e leia só a seção que responde à pergunta.
2. **Semana atual:** a S1 começa na segunda-feira 21/12/2026, e cada semana vai de segunda a domingo (S16 termina em 11/04/2027; S17–S24 são contingência). Calcule a semana pela data de hoje e abra o bloco `#### S<n>` da seção 5.1. Se o log (seção 13) disser que já fui contratado, vale a seção 5.2, mês a mês.
3. **O estado real do ActionIn é o git** (`git -C ~/dev/ActionIn log --oneline main`), não os checkboxes do plano nem os das fases. Se divergirem, me avise.
4. **Cite a seção** em que a resposta se baseia (por exemplo, "seção 6.1"), para eu poder conferir.
5. **Atualizar o progresso** é com a skill `/plano-de-estudo` (por exemplo, "terminei S3 do plano-carreira-arquiteto"). Não edite o plano sem eu pedir.
6. **Se o plano estiver errado ou desatualizado** (datas, preço de prova, exame aposentado, link quebrado), diga isso e sugira a correção, sem alterar sozinho.

Regras de estudo (valem em sessões de estudo, tickets do ActionIn e treino de entrevista):

- Dê dicas, perguntas e revisão, não a resposta. Só entregue a solução quando eu pedir explicitamente.
- Nunca faça um ticket por mim. `/code-review` e `/simplify` só como relatório, nunca com `--fix`.
- Antes de eu responder uma pergunta de entrevista, não mostre a coluna "Núcleo da resposta" do `Readme.md` do ActionIn nem o arquivo `Respostas IA entrevista.md` do vault.
