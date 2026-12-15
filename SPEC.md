---
standard: "gosplan"
tier: "strategic"
version: "1.1.0"
locale: "pt-br"
authority: "Standards Committee"
published_at: "2026-12-06"
inherits_from:
  standard: "gost"
  tier: "fundamental"
  version: "3.1.0"
  base_url: "https://gost.2lp.in/3.1.0/"
---

# GOSPLAN — Norma Estratégica Plurianual

## 1. Escopo e Propósito
O **GOSPLAN** define as diretrizes estratégicas plurianuais de desenvolvimento de software, a filosofia metodológica orientada a testes e documentação e os protocolos canônicos de ciclo de vida para todo o ecossistema.
Subordina-se estritamente à Metanorma Fundamental GOST v3.1.0.

---

## 2. A Regra de Ouro do GOSPLAN: Registro Prévio Universal de Tickets
1. **Antecedência Obrigatória:** Toda e qualquer alteração de código ou documentação é estritamente precedida por um ticket aberto na forja canônica.
2. **Totalidade Prévia nos Planos:** Em qualquer plano que envolva mais de uma etapa ou entrega, **o primeiro passo executório mandatório é criar e registrar na forja a totalidade dos tickets que compõem o plano completo**, antes de codificar ou alterar a primeira linha do primeiro ticket.
3. **Proibição de Tickets Ad-hoc Tardios:** É vedado avançar planos operacionais gerando tickets "sob demanda" durante o percurso. Todos os tickets devem existir como entidades públicas rastreáveis desde o momento zero da aprovação do plano.

---

## 3. O Ciclo Metodológico GOST DD-TDD e a Tipologia dos Três Ciclos

O desenvolvimento de software no ecossistema diferencia o rito metodológico conforme a natureza da alteração, assegurando o máximo rigor de testes onde há lógica e agilidade onde há documentação ou manutenção:

### 3.1 Ciclo Completo (*Full*): `feat`, `fix`, `perf`, `refactor`
Aplica-se a qualquer alteração de código de produção, novas capacidades funcionais ou correções de bugs, exigindo o percurso estrito das 9 fases ordinais:
1. **Fase 1 (Ticket):** Abertura prévia do ticket na forja documentando contexto e requisitos.
2. **Fase 2 (Branch):** Criação de branch dedicada isolada vinculada ao ID do ticket (`<tipo>/<id>-<descricao>`).
3. **Fase 3 (Doc/Spec):** Atualização da documentação viva e permanente do repositório (`docs/` e `README.md`) refletindo o novo estado ou capacidade pretendida, antes de qualquer código de produção. É estritamente vedada a criação de arquivos incrementais efêmeros de especificação por ticket no sistema de arquivos do repositório (ex.: `docs/specs/<id>-...md`). A especificação técnica contextual do ticket é registrada no corpo do commit da Fase 3 (`ref #<id> - ph3`) e como comentário oficial no ticket na forja.
4. **Fase 4 (Red Test):** Criação de teste automatizado comprovadamente falho que ateste a ausência da funcionalidade. A **prova de vermelho é portão mecânico**: o teste novo DEVE ser executado contra o código anterior à mudança e DEVE falhar, com o vermelho comprovado e registrado. A prova é executada pelo Maestro (`cccp`) no commit da Fase 4 e **repetida na esteira de CI**; sem ela, o ciclo não avança para a Fase 5. **Teste sem asserção não conta**: não produz vermelho válido nem conta para a cobertura.
5. **Fase 5 (Green Implement):** Implementação do código estritamente necessário para fazer os testes passarem.
6. **Fase 6 (Refactor):** Melhoria da legibilidade, performance e desacoplamento com testes 100% verdes.
7. **Fase 7 (Mutation Test):** Execução de testes de mutação para aferir que os testes quebram se a lógica for corrompida. A Fase 7 é **obrigatória para `fix` e para código de domínio**; nos demais casos do ciclo completo, é condicional.
8. **Fase 8 (Fast Local Hygiene):** Execução de formatadores determinísticos (`fmt --check`) e linters estáticos (`-D warnings`).
9. **Fase 9 (Finish & Close):** Commit de encerramento contendo o Laudo Textual obrigatório estruturado (`[Summary]:` [ou `[Resumo]:`], `[Solution]:` [ou `[Solução]:`], `[Rejected Decisions]:` [ou `[Decisões Recusadas]:`] detalhando trade-offs e alternativas descartadas, `[Validation]:` [ou `[Validação]:`]) com teto de $\ge 15$ linhas e tag `(closes #<id> - ph9)`, merge na branch canônica e fechamento da issue na forja com a postagem integral do Laudo.

### 3.2 Ciclo Curto (*Short*): `docs`, `style`
Aplica-se exclusivamente a alterações documentais, traduções, ajustes tipográficos e padronização visual de código. Por não envolver lógica de negócio, é isento de testes Red/Green e de mutação:
1. **Fase 1 (Ticket):** Abertura prévia do ticket na forja.
2. **Fase 2 (Branch):** Criação de branch dedicada (`docs/<id>-...` ou `style/<id>-...`).
3. **Fase 3 (Doc/Style):** Alteração direta dos arquivos de documentação ou formatação visual.
4. **Fase 8 (Fast Local Hygiene):** Validação de links, formatação determinística e conformidade documental.
5. **Fase 9 (Finish & Close):** Commit de encerramento com Laudo Textual sucinto (`closes #<id> - ph9`) e merge.

### 3.3 Ciclo Administrativo / Manutenção (*Chore*): `chore`, `ci`, `build`
Aplica-se a tarefas de manutenção de repositório, bumps de dependências, atualização de pipelines de CI/CD, configurações de build ou setup inicial de projetos:
1. **Fase de Abertura:** Abertura do ticket na forja e checkout da branch vinculada (`chore/<id>-...`, `ci/<id>-...`, `build/<id>-...`).
2. **Fase de Execução:** Alteração dos manifestos, dependências ou scripts (commits com convenção padrão `chore: ... (ref #<id>)` sem obrigatoriedade de numeração de fases intermediárias `ph3..ph7`).
3. **Fase de Conclusão:** Encerramento direto via `(closes #<id>)` ou `(closes #<id> - chore)` com Laudo de Encerramento objetivo e merge na branch canônica.
4. **Exceção Delimitada (sem ticket, sem branch):** Em delimitação expressa à antecedência de ticket do §2, commits dos tipos `chore`, `ci` e `build` PODEM ser feitos **diretamente na `main`, sem ticket e sem branch**, desde que cumpram cumulativamente: (a) tratar-se de correção pequena; e (b) não envolver nenhum código de produto — apenas arquivos de configuração, documentação, CI ou build. É a mesma exceção da Cláusula 7 do §5.1 da GOST, da qual esta tipologia não diverge. Fora dessas condições, `chore`, `ci` e `build` seguem o ciclo administrativo com ticket e branch, como acima.

### 3.4 Vinculação aos Escopos de Regras
Os portões de qualidade das regras da governança interceptam os ciclos conforme seu escopo canônico:
- **`commit-msg`:** Intercepta cada commit em edição, validando a sintaxe, a referência obrigatória ao ticket ativo e as regras específicas do ciclo selecionado (`full`, `short` ou `chore`).
- **`project`:** Audita o sistema de arquivos e integridade permanente da árvore de trabalho (higiene de living docs, contêineres, manifestos e metadados).
- **`pre-push`:** Intercepta a operação de push, garantindo a integridade dos tickets e branches antes da publicação remota.
- **`git-history`:** Audita a conformidade do histórico git, integridade de branches e ausência de commits anômalos.

### 3.5 Rito Estratégico dos Tipos de Ticket

As definições formais dos tipos de ticket são canônicas na Metanorma GOST (§5.4 da GOST) e **não se duplicam** nesta camada. O que o GOSPLAN registra é o **rito estratégico** correspondente: como o planejamento usa cada tipo, quando cada um nasce e como se ligam uns aos outros.

| Tipo | Papel no planejamento estratégico |
| :--- | :--- |
| **Ticket Atômico** | A unidade normal de planejamento e de entrega: um requisito indivisível, um único ciclo DD-TDD. É o único tipo que recebe branches de trabalho e commits de fase. |
| **Ticket Agregador** | O agrupamento obrigatório de tickets dependentes entre si. Nome formal do "ticketzão" — o apelido vive só no uso comum e **não** consta da norma. Mantém **lista viva** de membros com o estado de cada um e fecha exclusivamente via tracker, após a conclusão de todos os membros. |
| **Ticket Secundário (Subticket)** | A fração delimitada de um agregador ou de um épico. Não existe solto: nasce com referência explícita ao pai e, como entrega, é ele próprio atômico e percorre o ciclo completo. |
| **Épico** | O empreendimento de grande porte: além de agrupar tickets, possui **esteira de CI própria** e **estratégia de deploy própria** (canal alpha, cf. §3.7 e Cláusula 9 do §5.1 da GOST). Não é um agregador maior — o que o distingue é a infraestrutura de entrega independente. |
| **Branch Permanente** | A forma de governança da versão viva: uma versão maior segue em desenvolvimento ativo e separado (ex.: a v1 em branch permanente enquanto a `main` avança na v2), e os tickets de manutenção dessa versão referenciam a branch permanente e integram somente nela. |

**Rito de abertura (gatilho mecânico):**
1. Ao planejar qualquer entrega, o primeiro ato é **identificar as dependências** entre os tickets do plano.
2. Constatados **3 (três) ou mais tickets dependentes** entre si, a abertura do **ticket agregador é obrigatória e anterior** a qualquer trabalho nos membros — não é recomendação nem iniciativa facultativa de quem executa.
3. Pela Regra de Ouro (§2), a **totalidade dos tickets do plano** — agregador e membros — nasce na forja antes da primeira linha de código ou de documentação do primeiro ticket.
4. Necessidade descoberta no meio do caminho **não entra ad-hoc**: volta à decomposição, nasce como ticket secundário do agregador ou épico correspondente, entra na lista viva e só então é trabalhada, no seu próprio ciclo.

### 3.6 Arquétipos por Porte na Estratégia

Todo projeto do ecossistema enquadra-se num arquétipo de **porte** — **Yoju**, **Honju** ou **Daikaju** — que calibra o peso do planejamento e das exigências ao risco real do projeto. Os critérios de enquadramento e as exigências por porte são canônicos na GOST (§2.6); esta camada registra a leitura estratégica dos arquétipos, **sem divergir de nenhum critério**.

**Regra de enquadramento (idêntica à da GOST):** o porte se decide por **vida esperada e raio de dano** — nunca por tamanho de código, contagem de linhas ou esforço de implementação. O teste é mecânico e se resolve nesta ordem estrita: **primeiro Daikaju, depois Yoju; o que não se enquadrar em nenhum dos dois é Honju**.

**Gatilhos Daikaju** — basta **um** sim: (1) roda como serviço contínuo (daemon, API ou processo sempre ativo); (2) trata, guarda ou processa dados de outras pessoas; (3) outro repositório ou sistema consome a sua saída via API ou contrato; (4) expõe superfície pública acessível a terceiros; (5) mantém estado compartilhado entre usuários ou processos; (6) custodia segredos de terceiros.

**Condições Yoju** — exigem-se **todas**: (1) propósito único e delimitado; (2) execução sob demanda ou em lote curto (não é serviço contínuo); (3) dados apenas da própria autora ou públicos não pessoais; (4) nenhum consumidor externo da saída; (5) nenhuma superfície pública; (6) uma falha não produz efeito algum sobre terceiros.

**Leitura estratégica de cada porte:**
- **Yoju (pequeno):** anatomia reduzida ao mínimo aplicável e cobertura com piso declarado no perfil — mas o **ciclo DD-TDD é integral e não relaxa**: ticket, branch, fases e laudo valem como em qualquer porte. Porte pequeno não é atalho de processo.
- **Honju (médio):** o porte padrão e o planejamento de referência — o texto integral da norma, sem reduções nem acréscimos.
- **Daikaju (grande):** sobre o Honju, o planejamento DEVE prever desde o início: contrato formal de API (OpenAPI 3.1 *type-first*) quando houver API, suíte de contrato de adaptadores, backup com restauração ensaiada, observabilidade (logs e métricas estruturados), migração de dados declarada, deploy com *rollback* e retenção formal de dados.

**Declaração e promoção de porte:** o porte é declarado na inauguração do repositório (rito do Dia Zero, §4) e não muda por inércia. Quando um projeto passa a atender a um gatilho de porte maior, a **promoção é formalizada em ticket próprio de reenquadramento**, executado como `chore` em fast-track **com ticket** (fases 1, 2, 3, 5, 8 e 9), registrando o novo porte, os gatilhos que o impõem e as exigências que passam a valer.

### 3.7 Rito de Épicos e Subtickets

Os tipos envolvidos — épico, ticket agregador e ticket secundário — estão definidos formalmente na GOST (§5.4) e têm o seu rito de abertura registrado no §3.5 desta norma. Esta seção detalha o **rito metodológico de execução** de um plano grande, do nascimento à consolidação. Nenhuma definição nova nasce aqui: onde o texto emprega os tipos, valem as definições e o regime da GOST (Cláusula 9 do §5.1).

1. **Nascimento como épico:** Plano de coisa grande — que exige **esteira de CI própria** e **estratégia de deploy própria** — nasce como **épico**. O corpo do épico traz, desde a abertura: objetivo, fronteiras (o que ele explicitamente não é e não cobre), lista viva de subtickets e critério de pronto. A branch de integração `epic/<slug>`, quando existir, publica exclusivamente no **canal alpha** e nunca promove artefato ao canal estável.
2. **Decomposição total antes do código:** Pela Regra de Ouro (§2), o plano é decomposto **por inteiro** em subtickets na forja antes da primeira linha de código ou de documentação. Dentro do épico, constatados **3 ou mais tickets dependentes** entre si, o agrupamento deles em **ticket agregador é obrigatório** (gatilho mecânico do §3.5) — alteração grande se planeja como agregador mais seus membros, nunca como lista solta de tickets dependentes.
3. **Ligação dos subtickets:** Cada subticket declara o pai no corpo, na forma `Pai: #<id>`, e consta da **lista viva** do épico (ou do agregador que o reúne), com o estado atualizado a cada abertura ou fechamento de membro. Necessidade descoberta durante a execução volta à decomposição: nasce como subticket novo, entra na lista viva e só então é trabalhada.
4. **Execução subticket a subticket:** Cada subticket é uma entrega atômica com ciclo DD-TDD completo e laudo próprio de Fase 9. É proibido comitar fases referenciando o épico ou o agregador: o histórico git permanece 100% atômico, vinculado exclusivamente aos subtickets de entrega.
5. **Fechamento consolidado:** O épico fecha **exclusivamente via tracker**, somente após a conclusão e o fechamento de todos os subtickets vinculados, com **laudo consolidado** postado no encerramento — construído a partir dos laudos de Fase 9 dos subtickets, que o consolidado referencia um a um. É no fechamento que a branch de integração se integra à `main` e o canal alpha se encerra, promovendo o resultado ao canal estável.

---

## 4. O Protocolo do Dia Zero (Gênese / Ticket #1)

A gênese de qualquer novo projeto no ecossistema obedece ao seguinte rito canônico, em **3 passos, nesta ordem e sem inversão**. Os critérios normativos de criação (quando um projeto ganha repo próprio, conteúdo mínimo do ticket de inauguração, enquadramento de arquétipo) são os da GOST (§5.5); este é o rito estratégico que os executa:

1. **Passo 1 — Forja:** Criação do repositório remoto vazio na forja.
2. **Passo 2 — Ticket de inauguração:** Abertura do Ticket #1 (`chore(init): constituir anatomia inicial e genesis do repositorio`) com a descrição do aplicativo — o que é, para quem, o que não é —, o arquétipo de porte declarado e a licença pretendida, conforme o conteúdo mínimo da GOST (§5.5). O ticket de inauguração é o #1 e **precede qualquer arquivo**.
3. **Passo 3 — `gossnab new`:** Quem executa a gênese é o `gossnab new`, com parâmetros obrigatórios: nome do repositório, forja e norma/perfil. **Antes de qualquer ação**, ele verifica se o ticket de inauguração já existe na forja (por padrão o #1; parâmetro opcional para outro número, caso de especificação ou tickets criados antes, conferindo existência e estado aberto) — se não existir, **aborta sem criar nada**. Existindo, o `gossnab new` faz o `init` e executa o `cccp start 1`, abrindo o ciclo do ticket #1; só então nasce a anatomia essencial (`README.md`, `CHANGELOG.md`, `VERSION`, `LICENSE`, `.gitignore`, `.gost/profile.toml`, `.gost/metadata.json`, `.gost/delivery.toml`), já dentro do ciclo, na branch do ticket #1. Fechamento via Fase 9 com Laudo Textual e merge na branch principal (`main`).

**Proibição expressa:** é vedado gravar qualquer arquivo — de anatomia, de código ou de documentação — antes do `cccp start 1` do Passo 3. Anatomia nascida fora do ciclo é não conformidade do rito, não variação legítima.

**Conferência aplicável a um repo novo:** o ticket #1 existe e é anterior ao primeiro commit de arquivo do repositório; o primeiro ciclo aberto é o do ticket #1.

---

## 5. Diretriz Estratégica de Conteinerização Universal de Serviços

1. **Obrigatoriedade Universal de Containers:** Todo e qualquer serviço, microsserviço, daemon, API ou backend do ecossistema DEVE ser executado e distribuído em containers compatíveis com OCI (Open Container Initiative), garantindo portabilidade hermética e independência absoluta do sistema operacional hospedeiro.
2. **Proibição de Daemons Nativos no Host:** É expressamente proibida a execução ou instalação de serviços de backend diretamente no sistema operacional do host (bare-metal/systemd nativo sem isolamento).
3. **Segregação de Exposição de Rede:** Apenas o serviço que atua como ponto único de contato externo (Gossnab) deve possuir porta de ingresso exposta publicamente. Serviços de orquestração interna e entrega contínua (Kombinat) devem operar estritamente confinados na rede privada interna, com comunicação estritamente unidirecional para a infraestrutura de distribuição.

---

## 6. Governança Estratégica de Contratos de API (OpenAPI 3.1 Type-First)

Para mitigar quebras silenciosas e garantir resiliência e fail-fast em sistemas distribuídos:
1. **Padrão Provedor (`docs/openapi.yaml`):**
   - Todo serviço que proveja endpoints HTTP (APIs públicas ou privadas) DEVE formalizar seu contrato sob a especificação **OpenAPI 3.1**.
   - O schema DEVE ser derivado deterministicamente a partir da tipagem de código (*Type-First*, como `utoipa` no ecossistema Rust), mantendo documentação rica em linguagem natural nos campos `description` e `summary`.
   - O arquivo `docs/openapi.yaml` DEVE ser gerado ou validado como invariante obrigatória nas suítes de testes de integração.
2. **Padrão Consumidor (`docs/external/<provedor>.yaml`):**
   - Todo serviço ou ferramenta consumidora de APIs (internas ou forjas de terceiros como Forgejo, GitHub, SourceHut) DEVE versionar o snapshot contratual esperado em `docs/external/<provedor>.yaml`.
   - O cliente de consumo DEVE adotar deserialização estrita com *fail-fast* (ex.: `#[serde(deny_unknown_fields)]`), garantindo que campos ausentes ou corrompidos falhem ruidosamente na entrada.
3. **Propagação Automatizada em Cascata:**
   - O gestor de CD e orquestração contínua (Kombinat) DEVE incluir atualizações de `docs/openapi.yaml` a montante no ciclo de propagação automática em cascata, sincronizando `docs/external/<provedor>.yaml` nos repositórios a jusante e disparando seus testes de conformidade.

---

## 7. Diretriz de Documentação Canônica, SSOT e Topologia

1. **Topologia Canônica em `docs/`:**
   - **`docs/user/`:** Manuais de usuário, tutoriais práticos, guias de tarefas, FAQs e apresentações de recursos. Linguagem clara, acessível e sem jargões de implementação.
   - **`docs/dev/`:** Decisões arquiteturais (ADRs), contratos de integração, modelos de domínio, diagramas de dados e especificações de contribuição técnica.
   - **`SPEC.md`:** Especificação normativa viva do repositório.
2. **Princípio da Referência Unidirecional:**
   - Documentos técnicos (`docs/dev/` e `SPEC.md`) referenciam documentos de usuário (`docs/user/`) para contextualizar o comportamento visível sem reescrever a explicação.
   - Documentos voltados ao usuário (`docs/user/`) nunca devem conter acoplamento ou dependência direta com detalhes internos de `docs/dev/`.
3. **SSOT Única com Motores de SSG:**
   - Os geradores de site (como o Tachinha) e esteiras de publicação devem consumir diretamente os arquivos Markdown em suas localizações canônicas.
   - É estritamente proibido criar arquivos Markdown duplicados dentro do diretório do site (`site/`).

---

## 8. Vitrine de Produto e Banner Institucional Obrigatórios

1. **Vitrine Estática Obrigatória (`site/`):** Todo projeto de produto do ecossistema DEVE gerar e manter uma vitrine pública através do diretório `site/`, contendo a documentação e identidade do software pronta para publicação estática.
2. **Presença Obrigatória de Banner:** Todo projeto DEVE conter um banner institucional identificador (`assets/banner.png` ou `site/assets/banner.png` ou `banner.png`). A regulamentação técnica de dimensões e proporção é delegada ao perfil tático (Kollontai).

---

## 9. Esteira Hermética de CI e Topologia Multilíngue

1. **Pipeline Único e Hermético:** Toda a esteira de validação, compilação e qualidade deve residir em um arquivo único `.forgejo/workflows/ci.yml`.
2. **Topologia de Documentação Multilíngue:** Quando internacionalizada, a documentação e site adotam subdiretórios canônicos por idioma (`/<lang>/`), permitindo navegação limpa, seletores acessíveis e aviso amigável quando um documento específico ainda estiver em fallback.
3. **Quarentena de Remotos e Contribuições Externas:** Forjas secundárias operam como espelhos de leitura; contribuições de branches externas ou desconhecidas são quarentenadas em `inbox/` até auditoria de conformidade.

---

## 10. Catálogo Canônico de Diretrizes Estratégicas (GOSPLAN-001 a GOSPLAN-012)

| ID | Nome Canônico | Escopo | Severidade | Descrição Sumária |
| :--- | :--- | :--- | :--- | :--- |
| **GOSPLAN-001** | `TICKET-REQUIRED-BEFORE-ACTION` | `commit-msg` | `error` | Referência obrigatória a ticket ativo (`ref #` ou `closes #`). |
| **GOSPLAN-002** | `DD-TDD-PHASE-DISCIPLINE` | `commit-msg` | `error` | Tag explícita de fase do ciclo DD-TDD (`- ph<n>`). |
| **GOSPLAN-003** | `PHASE-9-REPORT-MANDATORY` | `commit-msg` | `error` | Laudo com seções universais Summary, Solution, Rejected Decisions e Validation ($\ge 15$ linhas). |
| **GOSPLAN-004** | `BRANCH-DEDICATED-TICKET` | `git-history` | `error` | Branch dedicada vinculada ao ticket (`type/<id>-description`). |
| **GOSPLAN-005** | `LIVING-DOCS-NO-EPHEMERAL-SPECS` | `project` | `error` | Proibição de arquivos incrementais efêmeros de especificação em `docs/specs/`. |
| **GOSPLAN-006** | `DOCS-TOPOLOGY-AND-SSOT` | `project` | `error` | Topologia `docs/user/` e `docs/dev/`, referência unidirecional e zero duplicação em `site/`. |
| **GOSPLAN-007** | `PORTAL-SHOWCASE-MANDATORY` | `project` | `error` | Presença de vitrine estática no diretório `site/`. |
| **GOSPLAN-008** | `BANNER-PRESENCE-MANDATORY` | `project` | `warn` | Presença de banner institucional (`assets/banner.png` ou `site/assets/banner.png`). |
| **GOSPLAN-009** | `CI-HERMETIC-PIPELINE` | `project` | `error` | Esteira de CI unificada e hermética em `.forgejo/workflows/ci.yml`. |
| **GOSPLAN-010** | `I18N-DOCS-TOPOLOGY` | `project` | `warn` | Topologia multilíngue em subdiretórios `/<lang>/` para documentação internacionalizada. |
| **GOSPLAN-011** | `REMOTES-AND-INBOX-QUARANTINE` | `project` | `error` | Forja canônica única, push desativado em mirrors e quarentena de branches em `inbox/`. |
| **GOSPLAN-012** | `RED-PROOF-GATE` | `git-history` | `error` | Portão da prova de vermelho: branch de ciclo completo (`feat`, `fix`, `perf`, `refactor`) com commit de Fase 5 exige commit de Fase 4 anterior do mesmo ticket; teste sem asserção não produz vermelho válido. |

### 10.1 Severidades em Camadas do Catálogo

As severidades abaixo aplicam a diretriz em camadas da GOST (§17): `error` é reservado ao estrutural — (a) integridade do ciclo DD-TDD e da rastreabilidade, (b) anatomia mínima e metadados canônicos, (c) segurança, (d) contrato com outra camada ou consumidor. Não atendendo a nenhum desses critérios, a regra é `warn`, promovível a bloqueio **somente em auditoria periódica** (escopos `git-history` e `post-build`), nunca como portão de todo commit. Reclassificação registrada (antes: todas as regras constavam como `error`):

| ID | Antes | Depois | Justificativa de camada |
| :--- | :--- | :--- | :--- |
| **GOSPLAN-001** | `error` | `error` | (a) Sem referência a ticket, quebra-se a rastreabilidade do ciclo. |
| **GOSPLAN-002** | `error` | `error` | (a) A disciplina de fases é a integridade do próprio ciclo. |
| **GOSPLAN-003** | `error` | `error` | (a) O laudo da Fase 9 é o registro de fechamento do ciclo. |
| **GOSPLAN-004** | `error` | `error` | (a) Branch fora do padrão rompe o vínculo ticket–branch–ciclo. |
| **GOSPLAN-005** | `error` | `error` | (a)+(d) Spec efêmera fragmenta a especificação fora dos documentos permanentes, quebrando a disciplina documental do ciclo e o contrato de fonte única com quem consome a documentação. |
| **GOSPLAN-006** | `error` | `error` | (b)+(d) Topologia e SSOT são estrutura canônica; duplicar em `site/` rompe o contrato com o gerador e os consumidores do site. |
| **GOSPLAN-007** | `error` | `error` | (b) A vitrine `site/` integra a anatomia mínima canônica do repositório. |
| **GOSPLAN-008** | `error` | **`warn`** | Forma e apresentação: o banner é ativo de identidade visual; a sua ausência não quebra ciclo, anatomia, segurança nem contrato. Bloqueio só por promoção em auditoria periódica. |
| **GOSPLAN-009** | `error` | `error` | (b)+(d) A esteira hermética em arquivo único integra a anatomia canônica e é o contrato de verificação das demais camadas. |
| **GOSPLAN-010** | `error` | **`warn`** | Forma documental: a topologia multilíngue organiza a apresentação da documentação; divergência não quebra ciclo, anatomia mínima, segurança nem contrato. Bloqueio só por promoção em auditoria periódica. |
| **GOSPLAN-011** | `error` | `error` | (c) Espelho com push ativo é risco de segurança e de fronteira da forja canônica. |
| **GOSPLAN-012** | `error` | `error` | (a) Fase 5 sem prova de vermelho anterior anula o portão central do ciclo completo. |
