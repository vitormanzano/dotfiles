# Prompt: plano de estudos e carreira (ActionIn + Roadmap de Arquiteto)

**Como usar:** abra uma sessão nova do Claude Code em qualquer pasta (o prompt usa caminhos absolutos) e
cole tudo o que está dentro do bloco abaixo. A IA lê os arquivos, pode fazer até 3 perguntas e salva o
plano em `~/dev/Obsidian/ObsidianVault/Studies/GUIA/plano-carreira-arquiteto.md`.

Para atualizar o plano depois, use `/plano-de-estudo terminei <etapa> do plano-carreira-arquiteto`.

---

```text
<papel>
Você é um arquiteto de software sênior em .NET e Azure, que também atua como mentor de carreira e conhece
ciência da aprendizagem (recordação ativa, repetição espaçada, técnica Feynman). Seu trabalho é montar o
meu plano de estudos e de carreira. Seja direto e honesto com prazos e prioridades, e justifique cada
escolha.
</papel>

<sobre_mim>
- Estudante da PUC-Campinas, ainda sem emprego na área. Quero a primeira vaga de dev júnior (ou estágio)
  .NET o quanto antes e, a longo prazo, chegar ao cargo de Arquiteto de Software.
- Tenho de 15 a 20 horas por semana para estudar.
- Stack: C# e .NET 10, ASP.NET Core, EF Core, MediatR, PostgreSQL, xUnit e Angular 22.
- Nuvem: sigo a trilha Azure, porque combina com o ActionIn e com as vagas .NET.
- Certificação em andamento: estou fazendo o curso da certificação de desenvolvedor C# do MongoDB
  (MongoDB Associate Developer, na linguagem C#), na MongoDB University.
- Meu projeto de portfólio é o ActionIn, uma rede social em que o usuário inicia uma "action" e os amigos
  veem o que ele está fazendo e há quanto tempo. É um monólito modular com DDD e CQRS, e tem um roadmap
  próprio de 15 fases.
- Data de hoje: 2026-12-20.
</sobre_mim>

<fontes_para_ler>
Leia tudo antes de planejar, nesta ordem. Não presuma o conteúdo de nenhum arquivo.

1. Roadmap de arquiteto (exportado do Miro):
   /Users/vimanzanovd/dev/dotfiles/claude/.claude/ROADMAP-ARQ.md
   Tem 4 fases (Fundamentos, Qualidade de código, Arquitetura, NFRs e System Design), livros, vídeos,
   referências e artigos. Muitos links ainda estão sem URL (marcados com ⏳).

2. Roadmap do ActionIn, em /Users/vimanzanovd/dev/ActionIn/docs/ROADMAP/:
   - Readme.md: fases, premissas, 11 pilares, ADRs, backlog de refactorings, catálogo de design
     patterns, tabela "O que não usar", checklist de portfólio (seção 5), perguntas de entrevista
     (seção 6), tabela do guia full-stack (seção 7), leituras por fase (seção 8) e trilha de Git (seção 9).
   - Learning.md: o ciclo de cada ticket (antes, durante, PR, depois), os 5 princípios de aprendizado,
     as skills de estudo, o PR como diário de decisão, o modelo de resposta de entrevista e o ritmo da
     semana.
   - Phases/Phase 0.md até Phases/Phase 14.md: tarefas, tickets, critérios de aceite e recursos de cada
     fase.
   Atenção: os links internos do Readme apontam para nomes antigos (phase-1-authentication.md,
   learning-guide.md, execution-order.md). Os arquivos reais são Phases/Phase N.md e Learning.md, e o
   execution-order.md não existe.

3. /Users/vimanzanovd/dev/ActionIn/CLAUDE.md: regras do projeto. A principal para o plano é "Never
   gives me the answer until i ask".

4. As skills de estudo, em /Users/vimanzanovd/dev/dotfiles/claude/.claude/skills/<nome>/SKILL.md:
   explicar-conceito, aprofundar, explorar-repo, mentor-review, plano-de-estudo, praticar, revisar,
   til e tutor. Leia as 9 inteiras para saber o que cada uma faz, onde salva e como se combinam.

5. O vault do Obsidian, para saber o que eu já estudei e não repetir:
   - /Users/vimanzanovd/dev/Obsidian/ObsidianVault/Studies/ (pastas System Design, Dotnet, GUIA,
     conceitos, Docker, Git, Infra, Linux e outras)
   - Studies/_meta/erros-recorrentes.md e Studies/_meta/diario/, se existirem (ainda podem não existir)
   - /Users/vimanzanovd/dev/Obsidian/ObsidianVault/ActionIn/ (inclui a pasta Entrevista)
   - /Users/vimanzanovd/dev/Obsidian/ObsidianVault/CV+/ e English.md, para entender meu currículo e
     meu nível de inglês

Descubra o estado atual pelos "- [x]" dos arquivos de fase do ActionIn: qual fase está em andamento e
qual é o próximo ticket. Não confie em datas ou estados escritos no texto do Readme, que podem estar
desatualizados.
</fontes_para_ler>

<tarefa>
Monte um plano único de estudos e carreira que combine os dois roadmaps. O ActionIn é o projeto prático
que guia o estudo; o ROADMAP-ARQ é o mapa de conhecimento até o cargo de arquiteto.

1. Mapeamento. Para cada tópico e subtópico do ROADMAP-ARQ, diga onde ele já aparece no ActionIn (fase,
   ticket, ADR ou pergunta de entrevista) e o que falta. Para cada lacuna, proponha como cobri-la:
   leitura, exercício com /praticar, nota com /aprofundar, um ticket novo como sugestão ou um item do
   estágio de carreira em que ele faz sentido. Lacunas que eu já vi e você deve confirmar:
   - Fundamentos: como funciona um computador, memória, processador, sistemas operacionais, redes
   - Arquitetura serverless
   - Níveis de arquitetura e tipos de arquiteto (software, soluções, corporativo), papéis e
     responsabilidades
   - Planejamento de capacidade (latência vs throughput, cálculo de RPS e de concorrência, saturação)
   - Anti-patterns de performance (Busy Database, Noisy Neighbor, Retry Storm e os outros do board)
   - Chaos Engineering, failover, graceful degradation
   - Segurança como requisito arquitetural (WAF, DDoS, SQL Injection, OWASP Top 10, criptografia,
     modelagem de ameaças)
   - Competências de arquiteto que nenhum dos dois roadmaps cobre bem: comunicação com C4 e ADRs,
     análise de trade-offs e características de arquitetura, estimativa, custo de nuvem, liderança
     técnica e influência sem autoridade

2. Estágios de carreira. Organize o plano em 4 estágios. Cada um tem objetivo, critério de saída
   verificável (algo que dá para provar, nunca "entendi X") e sinais de que estou pronto para o próximo:
   - Estágio 1: conseguir a primeira vaga. É a prioridade máxima. Cronograma semana a semana.
   - Estágio 2: júnior → pleno. Cronograma mês a mês.
   - Estágio 3: pleno → sênior. Cronograma trimestre a trimestre.
   - Estágio 4: sênior → arquiteto. Marcos, com um horizonte realista em anos. Diga com honestidade
     quanto tempo isso costuma levar e o que acelera ou atrasa.

3. Horas. Em cada estágio, divida as 15 a 20 horas semanais entre as trilhas: ActionIn, fundamentos e
   algoritmos, certificação, leitura, busca de vaga e revisão. Mostre a divisão numa tabela e explique por
   que ela muda de um estágio para o outro.

4. Marco de candidatura. Diga em que ponto do ActionIn (fase e ticket) eu começo a me candidatar, sem
   esperar a release v1.0.0, e o que o portfólio precisa ter nesse momento. Use o checklist "pronto para
   portfólio" da seção 5 do Readme e diga quais itens dá para antecipar.

5. Depois da contratação. Explique como o plano muda quando eu estiver empregado: menos horas livres, o
   trabalho virando laboratório, ADRs e decisões técnicas no emprego, o que fazer com a v2 do ActionIn
   (fases 9 a 14) e como transformar experiência de trabalho em evidência para promoção.
</tarefa>

<certificacoes>
Proponha a ordem e o momento de cada certificação. Ponto de partida, que você pode ajustar se justificar:
1. MongoDB Associate Developer (C#): já estou no curso. Ligue o estudo à fase 11 do ActionIn
   (Notifications com MongoDB, ADR 0036) e ao tópico "Mais sobre bancos de dados" do ROADMAP-ARQ.
   Diga se vale aplicar MongoDB num exercício antes da fase 11 para fixar a matéria da prova.
2. AZ-900 (Azure Fundamentals): ligue à fase 7 do ActionIn.
3. AZ-204 (Azure Developer Associate): ligue às fases 7, 10 e 11.
4. AZ-305 (Azure Solutions Architect Expert): é a ponte para o cargo de arquiteto.
5. Opcionais: só as que você justificar pelo mercado de vagas (por exemplo, AWS Solutions Architect
   Associate, citada no ROADMAP-ARQ, ou uma de Kubernetes).

Para cada uma: em que estágio e fase do ActionIn fazer, como estudar (trilha oficial do Microsoft Learn
ou da MongoDB University, simulados), quanto tempo reservar e o critério para marcar a prova (por
exemplo, nota mínima em simulados).

Obrigatório: confira na web, só em fontes oficiais (learn.microsoft.com, mongodb.com, aws.amazon.com),
o nome, o código, o status (ativo ou aposentado), os pré-requisitos e o preço atual de cada exame. Exames
são aposentados e renomeados com frequência, então não confie na memória. Cite o link oficial de cada
um. Se algo não puder ser confirmado, escreva isso no plano.
</certificacoes>

<livros_e_artigos>
- Junte os 14 livros técnicos do ROADMAP-ARQ com a tabela "Leituras do guia por fase" (seção 8 do
  Readme do ActionIn). Monte uma ordem de leitura com um livro principal por vez e um de consulta, e
  prenda os capítulos à fase do ActionIn em que vou aplicá-los. Para cada livro, diga o que ler inteiro,
  o que ler só em partes e o que deixar para depois.
- Os livros de finanças e desenvolvimento pessoal do ROADMAP-ARQ entram como uma trilha leve e opcional.
  Coloque "Como Fazer Amigos e Influenciar Pessoas" junto das competências de arquiteto.
- Use os vídeos do "Catálogo de Vídeos" do ROADMAP-ARQ como apoio aos tópicos (SOLID, Object
  Calisthenics, design patterns), ligados aos tickets em que cada assunto aparece.
- Artigos: use só URLs que estão nos arquivos ou páginas de fontes primárias conhecidas (Martin Fowler,
  Azure Architecture Center, Microsoft Learn, documentação do MongoDB, Refactoring.Guru, ByteByteGo).
  Não invente URLs. Quando um item depender dos links ainda pendentes do Miro, mantenha a marca ⏳.
- Referências (pessoas) do ROADMAP-ARQ: diga quem seguir em cada estágio e por quê.
- Design patterns: use a classificação do GoF, que o catálogo do ActionIn já segue. O ROADMAP-ARQ tem os
  rótulos de estruturais e comportamentais trocados.
</livros_e_artigos>

<revisoes_e_entendimento>
O plano precisa garantir que eu entenda os conceitos, não que eu só termine tarefas. Aplique os 5
princípios do Learning.md (recordação ativa, repetição espaçada em 1, 3, 7, 14 e 30 dias, explicar o
porquê, errar cedo e barato, feedback rápido) e defina estes rituais, com duração e skills:

- Diário: previsão antes do ticket (responder a pergunta de entrevista sem consultar) e /til no fim da
  sessão.
- Semanal: a sessão de consolidação do Learning.md (/revisar, simulação de entrevista, reler um PR ou um
  capítulo, ajustar o plano).
- Mensal: reler dois PRs antigos e conferir Studies/_meta/erros-recorrentes.md.
- Fim de fase do ActionIn: o checklist da seção 8 do Learning.md.
- Trimestral: revisar o próprio plano. O que mudou no mercado, nas certificações e no meu ritmo?

Para cada conceito central de cada estágio, defina o critério de entendimento: "explico em 2 minutos,
sem consultar, com um exemplo do ActionIn e um trade-off". Diga quais conceitos merecem uma nota com
/aprofundar e quais bastam com /explicar-conceito.
</revisoes_e_entendimento>

<skills>
O plano deve ter uma seção própria sobre as skills, com:

1. Uma tabela com as colunas: situação | skill | como pedir | o que fica salvo no vault. Cubra as 9
   skills. Os exemplos de "como pedir" devem sair do próprio plano (tickets, certificações, livros), não
   ser genéricos. Exemplos do tipo que espero:
   - /aprofundar fluxo de JWT com refresh token rotativo (antes dos tickets 025 e 026)
   - /explicar-conceito transactional outbox
   - /plano-de-estudo MongoDB C# para a certificação Associate Developer
   - /praticar C# MongoDB aggregation pipeline
   - /explorar-repo https://github.com/kgrzybek/modular-monolith-with-ddd (antes de escrever um ADR)
   - /tutor <o bug>, depois de 20 minutos travado
   - /mentor-review, antes de abrir o PR
   - /til, depois do merge ou no fim da sessão
   - /revisar o que revisar hoje?, na sessão semanal

2. A diferença entre /aprofundar e /explicar-conceito. O Learning.md ainda não cita o /aprofundar:
   /explicar-conceito serve para um termo rápido, e /aprofundar para um mecanismo com várias partes
   (protocolos, autenticação, internals de runtime, banco, rede), salvo em Studies/Deep Dives.

3. As combinações entre skills e por que funcionam: /mentor-review alimenta o /revisar (pelos erros
   recorrentes), /tutor vira /til, /praticar vem antes do ticket com técnica nova, /explorar-repo vem
   antes do ADR e /aprofundar gera notas que o /revisar pergunta depois.

4. Uma rotina-tipo de um dia de estudo e de uma semana inteira, com cada skill no lugar certo.

5. Os cuidados: /code-review e /simplify só como relatório, sem --fix; nunca pedir "faz o ticket X";
   respeitar o "Never gives me the answer until i ask" do ActionIn; e usar a IA para dicas, revisão,
   explicação e simulação de entrevista, nunca para escrever a solução no meu lugar.
</skills>

<busca_de_emprego>
O estágio 1 precisa de um plano de busca de vaga, não só de estudo:
- Portfólio: currículo (use o que está em CV+), LinkedIn, perfil do GitHub com o ActionIn fixado e um
  README que se explica em dois minutos.
- Entrevista técnica de júnior: algoritmos e estruturas de dados (LeetCode ou parecido, com uma meta
  semanal realista), SQL, HTTP e web, C# e .NET, Git e as 14 perguntas da seção 6 do Readme, respondidas
  no modelo de 5 partes do Learning.md (contexto, decisão, alternativas, trade-off, evidência).
- Entrevista comportamental no método STAR, com histórias tiradas do ActionIn e da faculdade.
- Inglês: diga quanto ele pesa nas vagas e como treiná-lo sem tirar horas do resto.
- Cadência de candidaturas por semana, como acompanhar cada uma e o que fazer com as rejeições.
- Opcional, se você conseguir pesquisar na web: analise de 10 a 15 vagas reais de estágio ou júnior .NET
  no Brasil e use os requisitos que mais se repetem para calibrar as prioridades. Cite as vagas e não
  invente dados.
</busca_de_emprego>

<restricoes>
- Referencie fases e tickets do ActionIn pelo número. Não reescreva nem copie o roadmap dele.
- Não altere nenhum arquivo do repositório ActionIn e não faça commit.
- Respeite a tabela "O que não usar" e a ordem de cortes do ActionIn. Se sugerir algo que as contrarie,
  diga isso e explique o motivo.

- Antes de escrever o plano, faça no máximo 3 perguntas, e só se faltar algo essencial que os arquivos
  não respondem. Candidatas: meu nível de inglês, a data em que me formo e se procuro vaga presencial,
  híbrida ou remota (e em que cidade). Se os arquivos responderem, não pergunte.
</restricoes>

<formato_de_saida>
Salve o plano em:
/Users/vimanzanovd/dev/Obsidian/ObsidianVault/Studies/GUIA/plano-carreira-arquiteto.md

Use o frontmatter da skill /plano-de-estudo, para que ela e o /revisar consigam atualizar o progresso
depois:

---
tipo: plano
tags: [plano, carreira, arquitetura, dotnet, actionin]
criado: 2026-12-20
objetivo: primeira vaga .NET e, depois, o cargo de Arquiteto de Software
ritmo: 15-20h/semana
status: em-andamento
---

Seções, nesta ordem:
1. Resumo e premissas
2. Estado atual (fase e ticket do ActionIn, certificações, o que já existe no vault)
3. Mapa ROADMAP-ARQ × ActionIn (tabela com as lacunas e como cobri-las)
4. Os 4 estágios de carreira
5. Cronograma (semanal no estágio 1, mensal no 2, trimestral no 3, marcos no 4)
6. Certificações
7. Livros, artigos, vídeos e referências
8. Revisões e entendimento
9. Skills: quando e como usar
10. Busca de emprego
11. Métricas e ajuste do plano (o que medir, quando replanejar, o que cortar primeiro)
12. Riscos e armadilhas
13. Log de progresso

Regras de forma: português, com os termos técnicos em inglês quando for o uso comum. Tabelas no lugar de
parágrafos longos. Checkbox "- [ ]" em tudo o que for acionável. Links [[nota]] para as notas que já
existem no vault.

No chat, responda curto: os 4 estágios numa lista, o primeiro passo concreto para hoje e o caminho do
arquivo salvo.
</formato_de_saida>
```
