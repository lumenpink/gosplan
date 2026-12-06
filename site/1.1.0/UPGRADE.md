---
standard: "gosplan"
tier: "strategic"
version: "1.1.0"
replaces: "1.0.0"
valid_since: "1.0.0"
breaking: false
---

# Guia de Migração: Norma GOSPLAN 1.0.0 ➔ 1.1.0

Este documento consolida o alinhamento da camada estratégica **GOSPLAN** com a Metanorma Fundamental **GOST 3.1.0**.

---

## 1. Quebras de Contrato (*Breaking Changes*)

- Nenhuma quebra de ciclo DD-TDD ou estrutura de tickets.

---

## 2. Mutação de Regras Declarativas (`.gost/rules.toml`)

- **Modificadas (~):**
  - `GOSPLAN-006`: Permite artefatos normativos versionados (`RULES.md`, `UPGRADE.md`) em diretórios versionados de `site/`.
  - `GOSPLAN-010`: Lê `locales` / `languages` exclusivamente de `.gost/profile.toml` em vez de `GOSTVER`.

---

## 3. Ações Manuais Necessárias

1. Garantir `.gost/profile.toml` atualizado nos repositórios consumidores.

---

## 4. Ações Automatizáveis via Ferramenta

- `cccp gost setup` / `cccp profile upgrade`: Sincroniza a camada estratégica atualizada para `.gost/GOST.md` e `.gost/rules.toml`.
