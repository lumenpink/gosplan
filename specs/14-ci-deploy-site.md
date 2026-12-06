# Especificação Técnica — Publicação Contínua do Site `gosplan.2lp.in` (#14)

## 1. Contexto e Motivação
O site estático do GOSPLAN (`./site`, incluindo `site/1.1.0/RULES.md` e `site/1.1.0/RULES.toml`) estava ausente da esteira de publicação contínua e ainda não possuía Worker nem domínio customizado provisionados na Cloudflare (`gosplan.2lp.in` falhava na resolução DNS). Isso quebrava o carregamento em cascata da metanorma GOST v3.1.0, cuja camada estratégica aponta para `https://gosplan.2lp.in/1.1.0/RULES.toml`.

Três lacunas causavam esse estado:
1. `.forgejo/workflows/ci.yml` continha apenas o job `test`, sem o job `deploy-site` executando `cccp package upload site`.
2. `.gost/delivery.toml` omitia `domain = "gosplan.2lp.in"` na seção `[sites]`.
3. `site/_headers` não existia para definir cabeçalhos básicos de segurança HTTP.

## 2. Alternativas Descartadas e Decisões (para a Natasha)
- **Descartado:** invocar `wrangler` diretamente a partir do workflow do Forgejo Actions ou usar Cloudflare Pages legado via push de branch órfã. No ecossistema GOST/Kombinat, a publicação de sites estáticos deve ser desacoplada: o CI envia o bundle via `cccp package upload site` para Generic Packages no Gambi, e o Kombinat publica os Cloudflare Workers Static Assets mediante webhook.
- **Adotado:** replicar exatamente o padrão de `gost` e `gost-profile-lilya` (`deploy-site` em `gambi.2lp.in/lumen/gost-ci-shell:latest`, `domain = "gosplan.2lp.in"` em `.gost/delivery.toml` e `site/_headers`).
- **Rastreamento de `.gost/delivery.toml`:** adicionada exceção `!.gost/delivery.toml` no `.gitignore` para que o manifesto de entrega seja versionado e disponibilizado no checkout limpo do runner de CI (sem isso, `cccp package upload site` e `test_ci_deploy_site.sh` falhariam no runner).

## 3. Critérios de Aceite (DD-TDD)
1. **Fase 4 (Red Test):** `tests/test_ci_deploy_site.sh` falha enquanto o workflow, `delivery.toml` e `site/_headers` não estiverem configurados.
2. **Fase 5 (Green Implement):** job `deploy-site`, `domain = "gosplan.2lp.in"` e `site/_headers` adicionados; toda a suíte `tests/*.sh` e `cccp check --strict` passam.
3. **Fase 7 (Mutation Test):** mutações removendo `cccp package upload site` ou injetando `wrangler` são detectadas pelo teste.
