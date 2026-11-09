#!/usr/bin/env bash
# ==============================================================================
# 🧪 [TESTE] Validação do rules.toml e Locales do GOSPLAN (#3)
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
echo "🧪 [TESTE] Auditoria de Regras Estratégicas GOSPLAN (#3)"
echo "================================================================="

check "1. Verificando existência de rules.toml" test -f "$RULES_TOML"
check "2. Verificando existência de locales/pt-br.toml" test -f "$LOC_FILE"

check "3. Verificando prefixo estrito GOSPLAN-001 a 999 e escopos válidos" python3 -c '
import re
import tomllib

with open("'$RULES_TOML'", "rb") as f:
    rules = tomllib.load(f).get("rules", {})

assert len(rules) >= 4, f"Contagem insuficiente de regras: {len(rules)}"
for r_id, r_data in rules.items():
    assert re.match(r"^GOSPLAN-\d{3}$", r_id), f"ID inválido: {r_id}"
    scope = r_data.get("scope")
    assert scope in ["commit-msg", "project", "pre-push", "git-history"], f"Escopo inválido: {scope} em {r_id}"
'

check "4. Verificando paridade em locales/pt-br.toml" python3 -c '
import tomllib
with open("'$RULES_TOML'", "rb") as f:
    canon = tomllib.load(f).get("rules", {})
with open("'$LOC_FILE'", "rb") as f:
    loc = tomllib.load(f).get("rules", {})

for r_id in canon.keys():
    assert r_id in loc, f"Regra {r_id} ausente no locale"
assert "GOSPLAN-005" in canon, "Regra GOSPLAN-005 ausente em rules.toml"
assert canon["GOSPLAN-005"]["scope"] == "project", "GOSPLAN-005 deve ter scope project"
'

echo "================================================================="
if [ "$FAIL" -gt 0 ]; then
    echo "💥 $FAIL TESTE(S) FALHARAM."
    exit 1
fi
echo "🎉 Todos os testes de regras estratégicas passaram!"
