# Changelog

## [Unreleased]

### Documentation
- **spec:** cascata de versões da revisão 2026-12 — GOSPLAN 1.2.0 herdando a GOST 3.2.0, snapshot `site/1.2.0` e `UPGRADE.md` encadeado (`replaces` 1.1.0, `valid_since` 1.0.0) (ref lumen/gost#55)
- **spec:** rito estratégico dos tipos de ticket — atômico, agregador, secundário, épico e branch permanente (nova §3.5) (closes #19)
- **spec:** tipologia de ciclos atualizada — exceção chore/ci/build sem ticket (§3.3), Fase 7 obrigatória para fix e domínio e prova de vermelho como portão (§3.1), nova regra GOSPLAN-012 (§10) (closes #15)
- **spec:** arquétipos por porte Yoju, Honju e Daikaju registrados na estratégia (nova §3.6) (closes #16)
- **spec:** severidades do catálogo reclassificadas pela diretriz em camadas — GOSPLAN-008 e GOSPLAN-010 para warn, demais mantidas em error (§10.1) (closes #18)
- **spec:** rito de épicos e subtickets detalhado — nascimento, decomposição total, ligação e fechamento consolidado (nova §3.7) (closes #17)
- **spec:** rito do Dia Zero atualizado — 3 passos (forja, ticket de inauguração, gossnab new com verificação prévia e cccp start 1 antes do primeiro arquivo) (§4) (closes #20)

## [0.1.0] - 2026-12-15

### Features
- alinhar GOSPLAN 1.1.0 a GOST 3.1.0 (closes #13 - ph9)
- **spec:** publicar GOSPLAN 1.1.0 e site versionado (ref #13 - ph5)
- formalizar topologia ssot e regra GOSPLAN-005 (closes #9 - ph9)
- testes de mutação para topologia e GOSPLAN-005 (ref #9 - ph6)
- implementar topologia ssot e regra GOSPLAN-005 (ref #9 - ph5)
- testes para topologia ssot e GOSPLAN-005 (ref #9 - ph4)
- regras estrategicas e escopos lk (closes #8 - ph9)
- validar escopos e paridade de regras GOSPLAN (ref #8 - ph4)
- declarar regras estrategicas GOSPLAN-001 a 004 (ref #8 - ph3)
- tipologia dos 3 ciclos e escopos (closes #7 - ph9)
- validar os 3 ciclos e escopos no suite (ref #7 - ph4)
- formalizar 3 ciclos e escopos em SPEC.md (ref #7 - ph3)
- formalizar contratos openapi 3.1 e docs external (closes #6 - ph9)
- testes para governanca de contratos openapi (ref #6 - ph4)
- especificar contratos openapi e docs external (ref #6 - ph3)
- aprimorar fasedoc viva e laudo no dd-tdd (closes #5 - ph9)
- testes de fasedoc viva e laudo (ref #5 - ph4)
- especificar fasedoc viva e laudo completo (ref #5 - ph3)
- formalizar diretriz de conteinerizacao universal (closes #4 - ph9)
- adicionar testes de mutacao para conteinerizacao universal (ref #4 - ph6)
- implementar diretriz de conteinerizacao universal (ref #4 - ph5)
- adicionar teste para diretriz de conteinerizacao universal (ref #4 - ph4)
- especificar conteinerizacao universal de servicos (ref #4 - ph3)
- criar rules toml estrategico (closes #3 - ph9)
- formalizar diretrizes estrategicas e tickets (closes #2 - ph9)

### Refactoring
- purga de elementos obsoletos no gosplan (closes #12 - ph9)
- universalizar cabecalhos da fase 9 (closes #11 - ph9)
- adicionar mutante de summary ausente em laudo (ref #11 - ph6)
- implementar tokens universais em GOSPLAN-003 (ref #11 - ph5)
- especificar cabecalhos universais da fase 9 (ref #11 - ph3)
- sanear 11 regras estrategicas GOSPLAN (closes #10 - ph9)
- mutante de integridade em messages (ref #10 - ph6)
- implementar 11 regras estrategicas (ref #10 - ph5)
- especificar 11 regras estrategicas GOSPLAN (ref #10 - ph3)

### Documentation
- **spec:** alinhar GOSPLAN 1.1.0 a GOST 3.1.0 (ref #13 - ph3)
- especificar topologia ssot e GOSPLAN-005 (ref #9 - ph3)
- **spec:** formalizar diretrizes dd-tdd e registro previo (ref #2 - ph3)

### Testing
- **ci:** add deploy-site audit test (ref #14 - ph4)
- **spec:** testes red de GOSPLAN 1.1.0 (ref #13 - ph4)
- testar tokens universais em GOSPLAN-003 (ref #11 - ph4)
- definir testes para as 11 regras estrategicas (ref #10 - ph4)
- **spec:** testes das diretrizes estrategicas (ref #2 - ph4)

### Maintenance
- publish gosplan site via Kombinat (closes #14 - ph9)
- **site:** track delivery.toml in git (ref #14 - ph8)
- **site:** configure deploy-site and headers (ref #14 - ph5)
- constituir anatomia inicial e genesis (closes #1 - ph9)

## [Unreleased]

### Chore
- **ci:** publicar site gosplan.2lp.in via Generic Packages e Kombinat (closes #14)

### Features
- **spec:** alinhar GOSPLAN `1.1.0` à GOST `3.1.0`, atualizar `GOSPLAN-006`/`010` e publicar `site/1.1.0/` (closes #13)
- **rules:** universalizar cabeçalhos de laudo da fase 9 para inglês (closes #11)
- **rules:** sanear catálogo estratégico com as 11 diretrizes canônicas (closes #10)
- **docs:** formalizar topologia de documentacao ssot e regra GOSPLAN-005 (closes #9)
- **rules:** refatorar rules.toml estrategico com escopos e validadores lk de ciclo (closes #8)

- **spec:** formalizar a tipologia dos 3 ciclos (full, short, chore) vinculados aos escopos (closes #7)

- **contract:** formalizar contratos openapi 3.1 type-first e gestao de schemas em docs/external (closes #6)
- **ddtdd:** aprimorar fasedoc viva e laudo com decisoes recusadas (closes #5)
- **norma:** formalizar diretriz de conteinerizacao universal de servicos (closes #4)
- **rules:** criar rules.toml estrategico com validadores lua GOSPLAN-001 a 999 (closes #3)
- **spec:** formalizar diretrizes estrategicas do ciclo dd-tdd e registro previo (closes #2)

### Chore
- **init:** constituir anatomia inicial e genesis do repositorio (closes #1)
