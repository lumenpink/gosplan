---
standard: "gosplan"
tier: "strategic"
version: "1.2.0"
replaces: "1.1.0"
valid_since: "1.0.0"
breaking: false
---

# Guia de Migração: Norma GOSPLAN 1.1.0 ➔ 1.2.0

Este documento consolida as alterações contratuais e os passos operacionais para elevar um repositório regulado da versão `1.1.0` para `1.2.0`. A 1.2.0 é o elo estratégico da revisão de 2026-12 (pacote lumen/gost#50, cascata lumen/gost#55): herda a **GOST 3.2.0** e emite os ritos estratégicos novos sem quebrar os contratos da 1.1.0 — migração linear, com `replaces` na `1.1.0` e trilha válida desde a `1.0.0` (`valid_since`).

---

## 1. Quebras de Contrato (*Breaking Changes*)

- Nenhuma quebra: `breaking: false`. Todas as novidades são aditivas ou reclassificações de severidade justificadas pela diretriz em camadas da GOST (§17).

---

## 2. Mutação de Regras Declarativas (`rules.toml`)

- **Adicionadas (+):**
  - `GOSPLAN-012` (`RED-PROOF-GATE`): a prova de vermelho da fase 4 é portão mecânico do ciclo, executada pelo Maestro no commit e repetida na CI; teste sem asserção não produz vermelho válido.
- **Removidas (-):** nenhuma.
- **Modificadas (~):**
  - `GOSPLAN-008` e `GOSPLAN-010`: severidade reclassificada de `error` para `warn` pela diretriz de severidades em camadas (§10.1), com justificativa de camada por regra; as demais 10 regras seguem em `error`.
  - Todas as regras: `docs_url` passa a apontar para `https://gosplan.2lp.in/1.2.0/rules/<id>`.

**Novidades normativas:** rito estratégico dos tipos de ticket (§3.5); arquétipos Yoju/Honju/Daikaju na estratégia (§3.6); rito de épicos e subtickets (§3.7); exceção delimitada de `chore`/`ci`/`build` sem ticket (§3.3); fase 7 obrigatória para `fix` e domínio (§3.1); rito do Dia Zero em 3 passos (§4); herança atualizada para a GOST 3.2.0 (`inherits_from`).

---

## 3. Ações Manuais Necessárias

1. Nenhuma ação manual obrigatória: quem consome a GOSPLAN 1.1.0 pode migrar pela trilha automática. A adoção da 1.2.0 pelos repositórios da fábrica é voluntária e não é condição da cascata.

---

## 4. Ações Automatizáveis via Ferramenta

- `cccp profile upgrade`: atualiza a declaração da camada estratégica e remonta as regras a partir dos elos novos (GOST 3.2.0 → GOSPLAN 1.2.0 → Kollontai 2.4.0 → Lilya 2.4.0).
- `lunokhod check`: avalia o histórico e os tickets contra o catálogo novo, incluindo a GOSPLAN-012.
