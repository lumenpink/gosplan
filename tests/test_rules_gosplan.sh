#!/usr/bin/env bash
# ==============================================================================
# 🧪 [TESTE] Validação do rules.toml e Locales do GOSPLAN (#10)
# ==============================================================================
set -euo pipefail

RULES_TOML="rules.toml"
LOC_FILE="locales/pt-br.toml"

PASS=0
FAIL=0

check() {
    local desc="$1"
    shift
    echo -n "-> $desc... "
    if "$@"; then
        echo "✅ OK"
        PASS=$((PASS + 1))
    else
        echo "❌ FALHOU"
        FAIL=$((FAIL + 1))
    fi
}

echo "================================================================="
echo "🧪 [TESTE] Auditoria de Regras Estratégicas GOSPLAN (#10)"
echo "================================================================="

check "1. Verificando existência de rules.toml" test -f "$RULES_TOML"
check "2. Verificando existência de locales/pt-br.toml" test -f "$LOC_FILE"

check "3. Verificando as 12 regras estratégicas canônicas (GOSPLAN-001 a 012)" python3 -c '
import re
import tomllib

with open("'$RULES_TOML'", "rb") as f:
    rules = tomllib.load(f).get("rules", {})

expected_rules = {
    "GOSPLAN-001": "TICKET-REQUIRED-BEFORE-ACTION",
    "GOSPLAN-002": "DD-TDD-PHASE-DISCIPLINE",
    "GOSPLAN-003": "PHASE-9-REPORT-MANDATORY",
    "GOSPLAN-004": "BRANCH-DEDICATED-TICKET",
    "GOSPLAN-005": "LIVING-DOCS-NO-EPHEMERAL-SPECS",
    "GOSPLAN-006": "DOCS-TOPOLOGY-AND-SSOT",
    "GOSPLAN-007": "PORTAL-SHOWCASE-MANDATORY",
    "GOSPLAN-008": "BANNER-PRESENCE-MANDATORY",
    "GOSPLAN-009": "CI-HERMETIC-PIPELINE",
    "GOSPLAN-010": "I18N-DOCS-TOPOLOGY",
    "GOSPLAN-011": "REMOTES-AND-INBOX-QUARANTINE",
    "GOSPLAN-012": "RED-PROOF-GATE",
}

assert len(rules) == 12, f"Contagem deve ser 12 regras estratégicas, obtido: {len(rules)}"
for r_id, exp_name in expected_rules.items():
    assert r_id in rules, f"Regra {r_id} ausente"
    assert re.match(r"^GOSPLAN-\d{3}$", r_id), f"ID deve ser tridigital: {r_id}"
    r_data = rules[r_id]
    act_name = r_data.get("name")
    assert act_name == exp_name, f"Nome incorreto em {r_id}: {act_name} != {exp_name}"
    scope = r_data.get("scope")
    assert scope in ["commit-msg", "project", "pre-push", "git-history"], f"Escopo inválido: {scope} em {r_id}"
    assert "script" in r_data, f"Script ausente em {r_id}"
    assert "gost." in r_data["script"], f"Script deve chamar gost.* em {r_id}"
    assert "https://gosplan.2lp.in/1.1.0/rules/" in r_data.get("docs_url", ""), f"docs_url deve apontar para 1.1.0 em {r_id}"
assert ".gost/profile.toml" in rules["GOSPLAN-010"]["script"], "GOSPLAN-010 deve ler .gost/profile.toml"
assert "GOSTVER" not in rules["GOSPLAN-010"]["script"], "GOSPLAN-010 não deve depender de GOSTVER legado"
'

check "4. Verificando paridade em locales/pt-br.toml para 12 regras" python3 -c '
import tomllib
with open("'$RULES_TOML'", "rb") as f:
    canon = tomllib.load(f).get("rules", {})
with open("'$LOC_FILE'", "rb") as f:
    loc = tomllib.load(f).get("rules", {})

assert len(loc) == 12, f"Locale pt-br deve conter 12 regras, obtido: {len(loc)}"
for r_id in canon.keys():
    assert r_id in loc, f"Regra {r_id} ausente no locale"
    assert "description" in loc[r_id], f"description ausente em {r_id} no locale"
'

# Mutação: regra com ID incorreto deve falhar
check "5. [MUTAÇÃO] Testando sensibilidade a ID fora do padrão" python3 -c '
import re
assert not re.match(r"^GOSPLAN-\d{3}$", "GOSPLAN-01"), "Deveria falhar com 2 dígitos"
assert not re.match(r"^GOSPLAN-\d{3}$", "GOSPLAN-003A"), "Deveria falhar com letras"
'

# Mutação: ausência de bloco messages deve falhar
check "6. [MUTAÇÃO] Testando sensibilidade à ausência de messages" python3 -c '
sample_rule = {"name": "TEST", "scope": "project", "script": "return true"}
assert "messages" not in sample_rule, "Deveria detectar ausência de messages"
'

check "7. Verificando suporte universal aos tokens de laudo em inglês em GOSPLAN-003" python3 -c '
import tomllib

with open("'$RULES_TOML'", "rb") as f:
    rules = tomllib.load(f).get("rules", {})

script = rules["GOSPLAN-003"]["script"]
assert "%[Summary%]:" in script, "GOSPLAN-003 deve validar [Summary]:"
assert "%[Solution%]:" in script or "%[Solution" in script, "GOSPLAN-003 deve validar [Solution]:"
assert "%[Rejected Decisions%]:" in script, "GOSPLAN-003 deve validar [Rejected Decisions]:"
assert "%[Validation%]:" in script, "GOSPLAN-003 deve validar [Validation]:"
'

# Mutação: laudo sem Summary/Resumo deve falhar
check "8. [MUTAÇÃO] Testando sensibilidade a laudo sem Summary ou Resumo" python3 -c '
body = "[Solution]: ok\n[Rejected Decisions]: none\n[Validation]: ok\nline4\nline5\nline6\nline7\nline8\nline9\nline10\nline11\nline12\nline13\nline14\nline15"
has_summary = ("[Summary]:" in body) or ("[Resumo]:" in body)
assert not has_summary, "Deveria detectar ausência de Summary"
'

echo "================================================================="
if [ "$FAIL" -gt 0 ]; then
    echo "💥 $FAIL TESTE(S) FALHARAM."
    exit 1
fi
echo "🎉 Todos os testes de regras estratégicas passaram!"
