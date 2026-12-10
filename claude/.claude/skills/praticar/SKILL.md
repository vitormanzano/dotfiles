---
name: praticar
description: Use quando o usuário quiser exercícios práticos de programação ("quero praticar X", "me passa um exercício de Y", "desafio de código", "kata", "exercício de Go/C#/C/SQL"), ou pedir correção de um exercício gerado por esta skill ("corrige", "terminei o exercício", "pronto"). Cria exercícios com testes automatizados, corrige rodando os testes e ajusta a dificuldade.
argument-hint: <linguagem> <tema> [nivel]
---

# Praticar

Pasta de exercícios: `~/dev/praticar`
Pedido: $ARGUMENTS (se vazio, use a mensagem do usuário)

Estrutura: `~/dev/praticar/<linguagem>/<tema>/<NN>-<slug>/` e um `~/dev/praticar/progresso.md` com o histórico.

## Modo 1: criar exercício

1. Leia `~/dev/praticar/progresso.md` (se existir) para saber o nível do usuário nessa linguagem/tema e o que ele já fez. Não repita exercícios.
2. Defina a dificuldade:
   - Sem histórico → comece em **fácil** (a menos que ele peça outro nível).
   - Último exercício do tema resolvido de primeira → suba um nível.
   - Precisou de muitas tentativas ou dicas → mantenha ou desça.
3. Crie a pasta do exercício com:
   - `README.md`: enunciado claro, exemplos de entrada/saída, restrições, **o conceito que o exercício treina** e como rodar os testes. Nada de solução nem dica no README.
   - Arquivo de código com a **assinatura vazia** (stub) que compila/roda e falha nos testes.
   - **Testes** no framework nativo da linguagem (`go test`, `dotnet test` com xUnit, `cargo test`, `pytest`, `node --test`, script com `assert` em C, etc.). Cubra casos normais, de borda e de erro. Deixe os testes legíveis — eles também são especificação.
   - Configuração mínima para rodar (ex.: `go.mod`, `.csproj`). Rode os testes uma vez para confirmar que o stub compila e **falha** pelos motivos certos.
4. Prefira exercícios que se parecem com trabalho real (parsear um log, implementar um cache LRU, um middleware, uma query com JOIN, um worker com fila) a puzzles abstratos. Se houver um `plano-*.md` ativo no vault (`~/dev/Obsidian/ObsidianVault/Studies`), alinhe ao módulo atual.
5. No chat: uma frase sobre o objetivo, o caminho da pasta e o comando de teste. **Não dê a solução.** Se ele travar, ofereça o modo `/tutor`.

## Modo 2: corrigir

1. Rode os testes e mostre o resultado.
2. Se falhar: diga quais casos falharam e dê **uma dica** (não a correção). Deixe ele tentar de novo.
3. Se passar, revise como um mentor (no estilo de `mentor-review`, curto):
   - Corretude além dos testes (tem caso que os testes não pegam? se sim, adicione um teste novo e peça para ele resolver).
   - Idiomático na linguagem? Mostre a forma idiomática se diferente.
   - Complexidade de tempo/espaço e se dá para melhorar.
   - Legibilidade e nomes.
4. Mostre **uma** solução de referência alternativa só depois de ele passar nos testes, e só se ensinar algo novo.
5. Registre no `progresso.md`:
   ```
   | data | linguagem | tema | exercício | nível | tentativas | observação |
   ```
   Na coluna observação, anote o ponto fraco percebido (ex.: "esqueceu caso de lista vazia", "não usou defer"). Isso guia os próximos exercícios.
6. Ofereça o próximo exercício.
