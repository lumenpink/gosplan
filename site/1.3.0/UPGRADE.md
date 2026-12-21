---
standard: "gosplan"
tier: "strategic"
version: "1.3.0"
replaces: "1.2.0"
valid_since: "1.0.0"
breaking: false
---

# Guia de Migração: Norma GOSPLAN 1.2.0 ➔ 1.3.0

Este documento consolida os passos para elevar um repositório regulado da GOSPLAN `1.2.0` para `1.3.0`. A 1.3.0 é o elo estratégico da cascata da tranche §4.1 (lumen/gost#106): o texto estratégico **não muda** — a emissão reancora a herança na **GOST 3.3.0**, que publica as emendas do §4.1 (versionCode monotônico, lumen/gost#101; bump canônico com `ERR_BUMP_PUSH`, lumen/gost#89). A migração é linear e este elo substitui imediatamente a `1.2.0` (`replaces`), com trilha contínua válida desde a `1.0.0` (`valid_since`). Não há quebra de contrato nesta camada (`breaking: false`); as quebras vivem no guia da GOST 3.3.0.

---

## 1. O que muda

- **Herança reancorada:** `inherits_from` passa a declarar GOST `3.3.0` (`base_url` `https://gost.2lp.in/3.3.0/`).
- **Catálogo:** `docs_url` das regras GOSPLAN-001..012 apontam para `https://gosplan.2lp.in/1.3.0/rules/...`; enunciados e severidades inalterados.
- **Snapshot novo:** `site/1.3.0/` (RULES.md, RULES.toml, este UPGRADE.md); `versions.json` com `latest` 1.3.0.

## 2. Passos de Migração

1. **Consumidores do perfil:** atualizar o pin da cadeia para GOSPLAN `1.3.0` sobre GOST `3.3.0` e remontar o material compilado com `cccp profile assemble`.
2. **Planejamento de releases:** aplicar as quebras do §4.1 da GOST 3.3.0 (fórmula do `versionCode` e job de bump canônico) no plano de cada repo que distribui artefato — o rito estratégico (tickets, fases, laudo) não muda.
