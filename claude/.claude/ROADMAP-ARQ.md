# ROADMAP ARQ (board do Miro)

> Exportado do Miro em 20/12/2026: https://miro.com/app/board/uXjVETWIpZI=/
> O board tem 845 itens: 303 cards, 206 conectores, 135 prévias de link, 90 imagens, 28 vídeos incorporados, 43 textos, 10 stickies e 2 blocos de código.
> **Imagens:** todas as imagens foram vistas e descritas (🖼️), exceto as 13 fotos de perfil da seção Referências, que já estão identificadas pelo nome.
> **Pendente:** as URLs das 135 prévias de link e dos links presos nos itens ("Edit Link") só saem pelo Web SDK do Miro. Elas entram aqui quando o exportador rodar. Os pontos em que elas faltam estão marcados com ⏳.

---

## 1. Roadmap principal

A trilha segue esta ordem: **Largada → Fase 1 → Transição → Fase 2 → Transição → Fase 3 → Transição → Fase 4 → Parabéns**.
Cada "Transição" vem com 🖼️ um troféu, e a Largada com 🖼️ uma placa "START" sobre uma estrada.
Cada tópico do índice tem um grupo de subtópicos ligado a ele.

### Fase 1 — Fundamentos (Largada)

Índice dos tópicos: Fundamentos · Escolha uma linguagem · SQL e Bancos relacionais · Versionamento de Código · Repositórios Remotos · Redes e Internet · Fundamentos da WEB · APIs & Integrações · Segurança · Model-View-Controller · Docker

- **Fundamentos**
  - Como funciona um computador
  - Como os programas rodam na memória
  - Como os processadores funcionam
  - Sistemas Operacionais
  - Diferença entre linguagem compilada x interpretada
  - Linux (Ubuntu ou Debian), com o vídeo [Curso de Linux - Primeiros Passos](https://www.youtube.com/watch?v=6nN2EglOqCM&list=PLHz_AreHm4dlIXleu20uwPWFOSswqLYbV)
- **Escolha uma linguagem:** C#, Java, Go, Python, PHP, Rust, JavaScript, Ruby ou C++
  - Lógica de programação
  - Algoritmos e estruturas de dados
  - Paradigmas de Programação
    - Programação Procedural
    - Programação Funcional
    - Programação Orientada a Objetos: Abstração, Herança, Polimorfismo, Encapsulamento
- **SQL e Bancos relacionais**
  - Escolha um banco: MySQL, SQLite, PostgreSQL, MariaDB ou Oracle
  - Operações de CRUD
  - Relacionamentos
  - ACID
  - Transações
- **Versionamento de Código** 🖼️ logo do Git
- **Repositórios Remotos:** GitHub, GitLab, Bitbucket
- **Redes e Internet**
- **Fundamentos da WEB**
  - Como a internet funciona
  - O que é um Nome de Domínio
  - Como funciona um DNS
  - O que é uma URL (Estrutura)
  - Protocolo HTTP
  - Arquitetura cliente x servidor
  - O que é um servidor Web
  - Cache
- **Segurança**
  - HTTP vs HTTPS
  - Como funciona um sistema de login
  - Autenticação e autorização
  - CORS
  - Cookies
  - Sessão
  - VPN
  - Firewall
- **APIs & Integrações**
  - O que é uma API
  - APIs REST e RESTful
  - JSON – JavaScript Object Notation
  - Métodos HTTP (GET, POST, PUT, DELETE...)
  - HTTP – Códigos de status de resposta
  - HATEOAS
  - Paginação, filtros e versionamento em APIs
  - gRPC
  - GraphQL
  - HTTP3 (QUIC)
- **Model-View-Controller (MVC)**
  - Escolha um framework: NestJS, Spring Boot, Symfony, ASP.NET, Laravel, Flask, Ruby on Rails ou Django
- **Docker** 🖼️ logo do Docker
  - Conceitos de conteinerização
  - Comandos básicos
  - Imagens / Volumes / Network
  - Dockerfile
  - Docker Compose

### Transição → Fase 2 — Qualidade de código e engenharia

Índice dos tópicos: Mais sobre bancos de dados · Clean Code Principles · Orientação a Objetos Avançada · Princípios SOLID · Object Calisthenics · Princípios de qualidade de Código · Pirâmide de Testes · Design Patterns · Técnicas de Refactoring · Otimização e Performance · Básico das Cloud Providers · Pipelines de CI/CD

- **Mais sobre bancos de dados**
  - Bancos não relacionais: Document Store (ex.: MongoDB), Key-Value Store, Graph Database, Search Engine. O card tem um Edit Link para o artigo "Types of NoSQL databases" da AWS. ⏳
- **Clean Code Principles**
  - A regra do escoteiro
  - Use Nomes Significativos
  - Minimize a complexidade ciclomática
  - O que são Testes de unidade
  - Mantenha classes, métodos e arquivos pequenos
  - Formatação e estilo de código
  - Prefira exceções a retorno de códigos de erro
  - Evite passar booleanos e nulos
  - Comente apenas o necessário
  - Evite abstrações precipitadas e refatore sempre
  - O que são Funções puras
  - Seja consistente
- **Orientação a Objetos Avançada**, que se divide em Princípios SOLID, Object Calisthenics e Princípios de qualidade de Código
- **Princípios SOLID**
  - Single Responsibility Principle
  - Open Closed Principle
  - Liskov Substitution Principle
  - Interface Segregation Principle
  - Dependency Inversion Principle
- **Object Calisthenics**
  - Apenas um nível de indentação
  - Nunca usar ELSE
  - Envolva todos os tipos primitivos
  - Coleções de primeira classe
  - Apenas um ponto por linha
  - Não abrevie
  - Classes pequenas (máx. 50 linhas)
  - Apenas 2 variáveis por instância
  - Sem Getters / Setters
- **Princípios de qualidade de Código** 🖼️ capas de *Clean Code* (Robert C. Martin, edição em inglês) e *O Programador Pragmático*
  - DRY – Don't repeat yourself
  - KISS – Keep it simple, stupid
  - YAGNI – You ain't gonna need it
- **Pirâmide de Testes / Testes Automatizados**
  - Testes unitários: 80%
  - Testes de integração: 15%
  - Testes funcionais: 5%
- **Design Patterns**. Os rótulos abaixo estão como no board; os dois primeiros parecem trocados (veja a nota no fim).
  - "Padrões Estruturais": Observer, State, Strategy, Chain of Responsibility, Command, Iterator, Mediator, Memento, Visitor
  - "Princípios Comportamentais": Decorator, Facade, Proxy, Template Method, Adapter, Flyweight, Bridge, Composite
  - "Object Criacionais": Singleton, Simple Factory, Factory Method, Abstract Factory, Builder, Prototype
- **Técnicas de Refactoring** 🖼️ capa de *Refatoração* (Martin Fowler) e o mascote guaxinim do site Refactoring.Guru
  - O que é débito técnico
  - Code Smells
  - Métodos de Composição
  - Organização de Dados
  - Expressões condicionais
  - Simplificar chamadas de métodos
- **Otimização e Performance**
  - Cache Aside Pattern
  - Jobs Assíncronos
  - Concorrência e Paralelismo
  - Otimização e performance de SQL
  - CDN
- **Básico das Cloud Providers** 🖼️ selo AWS Certified Cloud Practitioner (Foundational) e uma tabela escura que compara os serviços equivalentes entre provedores de nuvem (o texto não é legível na miniatura)
- **Pipelines de CI/CD:** GitHub Actions, GitLab CI, Azure DevOps Pipelines, Jenkins

### Transição → Fase 3 — Arquitetura de Software

Índice dos tópicos: Arquitetura de Software · Níveis de Arquitetura · Tipos de Arquiteto · Papéis e Responsabilidades · Domain Driven Design · Modelagem Estratégica · Modelagem Tática · Arquitetura em Camadas · Monólito modular · Requisitos Não Funcionais (NFRs) · Planejamento de Capacidade · Escalabilidade e Performance · Consistência · Disponibilidade (HA) · Segurança como Requisito Arquitetural · Sistemas distribuídos e Padrões Arquiteturais

- **Arquitetura de Software**
  - **Níveis de Arquitetura** e o tipo de arquiteto de cada um:
    - Arquitetura de Aplicação → Arquiteto de Software (LLD)
    - Arquitetura de Solução → Arquiteto de Soluções (HLD)
    - Arquitetura Corporativa → Arquiteto Corporativo
  - **Papéis e Responsabilidades**: requisitos funcionais e não funcionais
    - Funcionais (exemplos do board):
      - O sistema deve enviar um e-mail de confirmação após o cadastro do usuário
      - O sistema deve permitir que o usuário faça login com e-mail e senha
      - O sistema deve calcular o total da compra com frete, descontos e impostos
    - Não funcionais (exemplos do board):
      - Disponível 99,9% do tempo (alta disponibilidade)
      - Suportar 1 milhão de usuários simultâneos (escalabilidade)
      - Responder às requisições em até 200 ms (performance)
- **Domain Driven Design** 🖼️ capas de *Domain-Driven Design* (Eric Evans) e *Aprenda Domain-Driven Design* (Vlad Khononov)
  - **Modelagem Estratégica**
    - Linguagem Ubíqua
    - Domínio e Subdomínios
    - Bounded Contexts
    - Context Map
    - Ferramentas: EventStorming, The Business Model Canvas, User Story Mapping, Domain Storytelling
  - **Modelagem Tática**
    - Entity
    - Value Object
    - Aggregate Root
    - Repository
    - Domain Service
    - Factory
- **Arquitetura em Camadas** 🖼️ capa de *Arquitetura Limpa* (Robert C. Martin)
  - Clean Architecture 🖼️ o diagrama clássico de círculos concêntricos de "The Clean Architecture" (Entities → Use Cases → Controllers/Gateways/Presenters → Frameworks & Drivers)
  - Arquitetura Hexagonal
  - Onion Architecture
  - Monólito modular 🖼️ diagrama "Modular Monolith": um único deploy com módulos internos isolados, cada um com sua própria camada de dados
- Outros estilos de arquitetura, cada um com imagens:
  - Arquitetura de Microsserviços 🖼️ capas de *Criando Microsserviços* e *Migrando sistemas monolíticos para microsserviços* (Sam Newman). Também tem um diagrama "Client App → API Gateway → microsserviços → bancos" e uma composição de logos que ilustra microsserviços poliglotas: serviços em TypeScript, Go e Python, bancos PostgreSQL, MongoDB e Redis, e mensageria com RabbitMQ. Por fim, um GIF animado de uma rede de serviços trocando mensagens.
  - Arquitetura Orientada a Eventos (EDA) 🖼️ capa de *Building Event-Driven Microservices* (Adam Bellemare)
  - Arquitetura Serverless

### Transição → Fase 4 — Requisitos Não Funcionais e System Design

- **Requisitos Não Funcionais (NFRs)**
  - **Planejamento de Capacidade**
    - Latência vs Throughput
    - Calcular a Carga (RPS – Requests Per Second)
    - Calcular a Concorrência Simultânea
    - Utilização e Saturação de Recursos
    - Taxa de Erros
  - **Escalabilidade e Performance**
    - Vertical Scaling vs Horizontal Scaling
    - Elasticidade (Auto Scaling)
    - Load Balancing
    - Bottlenecks
      - Banco de dados e estratégia de leitura: Database Replication, CQRS, Estratégias de Cache, Database Sharding
      - Redução de carga e latência: Assincronicidade/Filas de Mensageria, CDN
    - Performance Anti-Patterns
      - Busy Database
      - Instanciação Imprópria
      - Persistência Monolítica
      - Noisy Neighbor
      - Retry Storm
      - No Caching
  - **Consistência de Dados**
    - Tipos de Consistência
    - Teorema CAP
    - Idempotência
    - ACID vs BASE
  - **Disponibilidade, Resiliência e Tolerância a falhas**
    - Redundância
    - Failover
    - Zero Downtime Deployment
    - Graceful Degradation
    - Chaos Engineering
    - Tracing e Monitoramento
  - **Segurança como Requisito Arquitetural**
    - VPN
    - WAF
    - DDoS
    - SQL Injection
    - Criptografia de dados
- **AWS Certified** (recomendação) 🖼️ selos AWS Certified Solutions Architect – Associate e – Professional
- **System Design** ⏳: aponta para 4 prévias de link do ByteByteGo. O board traz este aviso: a plataforma ByteByteGo mudou de layout e ficou mais cara, mas o conteúdo gratuito mostrado na aula continua disponível nas novas categorias.
- **Parabéns** 🎉 🖼️ silhueta de um corredor rompendo a faixa de chegada

---

## 2. Treinamentos completos que eu indico

- ⏳ 10 prévias de link (cursos), sem URL por enquanto
- Vídeo: [Curso de Linux - Primeiros Passos](https://www.youtube.com/watch?v=6nN2EglOqCM&list=PLHz_AreHm4dlIXleu20uwPWFOSswqLYbV)

## 3. Banco de Imagens

São diagramas de apoio, montados com ícones de computador, servidor, banco de dados, Redis e RabbitMQ. O texto extraído deles:

- **Diferença entre linguagens** 🖼️ infográfico "How do C++, Java, Python work?", no estilo ByteByteGo. Compara a compilação nativa (C++), o bytecode com JVM/JIT (Java) e a interpretação (Python).
- **Problema N+1.** Os dois blocos de código mostram um N+1 clássico: uma consulta para buscar a lista e depois uma consulta para cada item dela.
  ```python
  conn = sqlite3.connect('exemplo.db')
  cursor = conn.cursor()
  cursor.execute("SELECT id, name FROM users")
  users = cursor.fetchall()
  for user in users:
      user_id, name = user
      cursor.execute("SELECT title FROM articles WHERE user_id = ?", (user_id,))
      articles = cursor.fetchall()
      for article in articles:
          # Executa alguma coisa...
  ```
  ```sql
  SELECT title FROM Articles WHERE user_id = 1;
  SELECT title FROM Articles WHERE user_id = 2;
  ...
  SELECT title FROM Articles WHERE user_id = 500;
  ```
- **No Caching vs Cache-Aside Pattern**: diagramas com `GET /api/v1/products/best-sellers`. No primeiro, cada requisição vai do cliente ao servidor e ao banco. No segundo, o servidor consulta o Redis antes do banco. 🖼️ Há também o diagrama de sequência "How Cache-aside Strategy Works?": cache miss → lê do banco → grava no cache → próximas leituras saem do cache.
- **Sem processamento assíncrono vs Com processamento assíncrono**: diagramas com ícones de código e de e-mail. No primeiro, o servidor envia o e-mail dentro da requisição. No segundo, a tarefa vai para uma fila no RabbitMQ e um worker envia o e-mail depois.

## 4. Artigos que irão te ajudar!

- ⏳ 105 prévias de link, sem URL por enquanto. Uma delas é o "Types of NoSQL databases", da AWS. Elas formam trilhas numeradas, ligadas por conectores (1 → 2 → 3…), e a ordem será mantida quando as URLs chegarem.
- [Why is HTTP not secure? (Cloudflare)](https://www.cloudflare.com/pt-br/learning/ssl/why-is-http-not-secure/)
- [O que é login? (Tecnoblog)](https://tecnoblog.net/responde/o-que-e-login/)

## 5. Catálogo de Vídeos

**SOLID**
- [SOLID, Clean Code e Design Patterns: Pare de Buscar o Código Perfeito!](https://youtu.be/yZRd_EWUs1g)
- [SOLID: O Que Ninguém Te Explicou Sobre Responsabilidade Única!](https://youtu.be/EWHTE1dQM4U)
- [SOLID: Open Closed Principle + Strategy Pattern](https://youtu.be/T6pF7BfAPIo)
- [Princípio de Substituição de Liskov](https://youtu.be/f6-5ANuTkys)
- [Interface Segregation Principle](https://youtu.be/jHbI9ej5O1Y)
- [Inversão de Dependências + Adapter](https://youtu.be/s8g32ePcPps)

**Object Calisthenics**
- [Técnicas para eliminar o ELSE](https://youtu.be/pW9Bb4PteWU)
- [A armadilha dos tipos primitivos](https://youtu.be/YGNH71KPIes)
- [Lei de Demeter](https://youtu.be/KXaPJhG9yCk)
- [Aumente a coesão das suas classes](https://youtu.be/_OKbQKjiKR8)
- [Pare de usar Getters e Setters](https://youtu.be/PXHqooNlkVM)

**Design Patterns**
- [Template Method](https://youtu.be/j5fGTi8ObK4) (aparece duas vezes no board)
- [Simple Factory](https://youtu.be/3-ESljj0jgI)
- [Adapter](https://youtu.be/Fg1kEjaaBrs)
- [State](https://youtu.be/OrCgWzpNszk)
- [Facade](https://youtu.be/4Aq9UHQ5f5Y)
- [Observer](https://youtu.be/mv9JxI85Ac8)
- [Decorator](https://youtu.be/7B60j9EGrrU)
- [Strategy](https://youtu.be/DzlXwgsc_AU)
- [Proxy](https://youtu.be/el1MtIPXTqo)
- [Singleton: multithreading e testes unitários](https://youtu.be/E8ey3HjSthg)

**Outros**
- [YAGNI: o maior erro que programadores cometem](https://www.youtube.com/watch?v=wjtfJ9c4KdM)
- [Microsserviços: a maior armadilha da arquitetura moderna (e DDD)](https://youtu.be/JXeJUfBCg4U)
- [Vídeo sem título](https://youtu.be/vRO0UfvsbDw)

## 6. Conteúdos que eu recomendo

- **Blogs de System Design e Arquitetura:** ⏳ 13 prévias de link
- **Newsletters:** ⏳ 3 prévias de link
- **Referências (pessoas):**
  - [Alex Xu](https://www.linkedin.com/in/alexxubyte/)
  - [Nina Durán](https://www.linkedin.com/in/ninadurann/)
  - [Raul Junco](https://www.linkedin.com/in/raul-junco/)
  - [Nelson Djalo](https://www.linkedin.com/in/nelsonamigoscode/)
  - [Vaughn Vernon](https://www.linkedin.com/in/vaughnvernon/)
  - [Neo Kim](https://www.linkedin.com/in/nk-systemdesign-one/)
  - [Martin Fowler](https://www.linkedin.com/in/martin-fowler-com/)
  - [Robert Martin](https://www.linkedin.com/in/robert-martin-7395b0/)
  - [Sam Newman](https://www.linkedin.com/in/samnewman/)
  - [James Lewis](https://www.linkedin.com/in/james-lewis-microservices/)
  - [Simon Brown](https://www.linkedin.com/in/simonbrownjersey/)
  - [Grady Booch](https://www.linkedin.com/in/gradybooch/)
  - [Gaurav Sen](https://www.linkedin.com/in/gkcs/)

## 7. Livros que eu indico

Os títulos foram lidos das capas.

**Técnicos**
1. Domain-Driven Design — Eric Evans
2. Criando Microsserviços — Sam Newman
3. Migrando sistemas monolíticos para microsserviços — Sam Newman
4. Arquitetura Limpa — Robert C. Martin
5. Aprenda Domain-Driven Design — Vlad Khononov
6. Refatoração — Martin Fowler
7. O Programador Pragmático — Andrew Hunt e David Thomas
8. System Design Interview, Vol. 1 — Alex Xu
9. System Design Interview, Vol. 2 — Alex Xu e Sahn Lam
10. Código Limpo — Robert C. Martin
11. Padrões de Projeto (GoF) — Gamma, Helm, Johnson e Vlissides
12. Fundamentos da Arquitetura de Software — Mark Richards e Neal Ford
13. Arquitetura de Software: As Partes Difíceis — Ford, Richards, Sadalage e Dehghani
14. Designing Data-Intensive Applications — Martin Kleppmann

**Finanças e desenvolvimento pessoal**
15. O Homem Mais Rico da Babilônia — George S. Clason
16. Os Segredos da Mente Milionária — T. Harv Eker
17. Pai Rico, Pai Pobre — Robert T. Kiyosaki
18. Nada Pode Me Ferir — David Goggins
19. Como Fazer Amigos e Influenciar Pessoas — Dale Carnegie

---

### Notas da extração

- No board, os grupos de Design Patterns parecem estar com os títulos trocados. Observer, State, Strategy, Command, Iterator, Mediator, Memento e Visitor são **comportamentais**, mas estão sob "Padrões Estruturais". Decorator, Facade, Proxy, Adapter, Flyweight, Bridge e Composite são **estruturais**, mas estão sob "Princípios Comportamentais". Template Method também está nesse segundo grupo, mas é comportamental.
- As 135 prévias de link aparecem só como miniatura para o conector do Miro. O endereço delas e o dos links presos aos itens só saem pelo Web SDK (veja o exportador).
