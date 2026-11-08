---
standard: "gosplan"
tier: "strategic"
version: "1.0.0"
locale: "pt-br"
authority: "Standards Committee"
published_at: "2026-11-08"
inherits_from:
  standard: "gost"
  tier: "fundamental"
  version: "3.0.0"
  base_url: "https://gost.2lp.in/3.0.0/"
---

# GOSPLAN — Norma Estratégica Plurianual

## 1. Escopo e Propósito
O **GOSPLAN** define as diretrizes estratégicas plurianuais de desenvolvimento de software, a filosofia metodológica orientada a testes e documentação e os protocolos canônicos de ciclo de vida para todo o ecossistema.
Subordina-se estritamente à Metanorma Fundamental GOST v3.0.0.

---

## 2. A Regra de Ouro do GOSPLAN: Registro Prévio Universal de Tickets
1. **Antecedência Obrigatória:** Toda e qualquer alteração de código ou documentação é estritamente precedida por um ticket aberto na forja canônica.
2. **Totalidade Prévia nos Planos:** Em qualquer plano que envolva mais de uma etapa ou entrega, **o primeiro passo executório mandatório é criar e registrar na forja a totalidade dos tickets que compõem o plano completo**, antes de codificar ou alterar a primeira linha do primeiro ticket.
3. **Proibição de Tickets Ad-hoc Tardios:** É vedado avançar planos operacionais gerando tickets "sob demanda" durante o percurso. Todos os tickets devem existir como entidades públicas rastreáveis desde o momento zero da aprovação do plano.

---

## 3. O Ciclo Metodológico GOST DD-TDD (9 Fases)

Todo ciclo de desenvolvimento segue o fluxo ordinal obrigatório:

1. **Fase 1 (Ticket):** Abertura do ticket na forja documentando contexto e requisitos.
2. **Fase 2 (Branch):** Criação de branch dedicada isolada vinculada ao ID do ticket (`<tipo>/<id>-<descricao>`).
3. **Fase 3 (Doc/Spec):** Atualização da documentação viva e permanente do repositório (`docs/` e `README.md`) refletindo o novo estado ou capacidade pretendida, antes de qualquer código de produção. É estritamente vedada a criação de arquivos incrementais efêmeros de especificação por ticket no sistema de arquivos do repositório (ex.: `docs/specs/<id>-...md`). A especificação técnica contextual do ticket é registrada no corpo do commit da Fase 3 (`ref #<id> - ph3`) e como comentário oficial no ticket na forja.
4. **Fase 4 (Red Test):** Criação de teste automatizado comprovadamente falho que ateste a ausência da funcionalidade.
5. **Fase 5 (Green Implement):** Implementação do código estritamente necessário para fazer os testes passarem.
6. **Fase 6 (Refactor):** Melhoria da legibilidade, performance e desacoplamento com testes 100% verdes.
7. **Fase 7 (Mutation Test):** Execução de testes de mutação para aferir que os testes quebram se a lógica for corrompida.
8. **Fase 8 (Fast Local Hygiene):** Execução de formatadores determinísticos (`fmt --check`) e linters estáticos (`-D warnings`).
9. **Fase 9 (Finish & Close):** Commit de encerramento contendo o Laudo Textual obrigatório estruturado (`[Resumo]:`, `[Solução e Alterações]:`, `[Decisões Recusadas]:` detalhando trade-offs e alternativas descartadas, `[Validação]:`) com tag `(closes #<id> - ph9)`, merge na branch canônica e fechamento da issue na forja com a postagem integral do Laudo.

---

## 4. O Protocolo do Dia Zero (Gênese / Ticket #1)

A gênese de qualquer novo projeto no ecossistema obedece ao seguinte rito canônico:
1. **Passo 1:** Criação do repositório remoto vazio na forja.
2. **Passo 2:** Abertura imediata do Ticket #1 (`chore(init): constituir anatomia inicial e genesis do repositorio`).
3. **Passo 3:** Clone local e checkout da branch `chore/1-...`.
4. **Passo 4:** Criação da anatomia essencial (`README.md` $\le 50$ linhas, `CHANGELOG.md`, `VERSION`, `LICENSE`, `.gitignore`, `.gost/config`).
5. **Passo 5:** Fechamento via Fase 9 com Laudo Textual e merge na branch principal (`main`).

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
