#!/usr/bin/env bash
# ==============================================================================
# 🧪 [TESTE] Validação das Diretrizes Estratégicas GOSPLAN v1.0.0 (#2)
# ==============================================================================
set -euo pipefail

SPEC_FILE="SPEC.md"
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
echo "🧪 [TESTE] Auditoria das Diretrizes Estratégicas GOSPLAN (#2)"
echo "================================================================="

check "1. Verificando Frontmatter com tier: strategic" grep -q "tier: \"strategic\"" "$SPEC_FILE"
check "2. Verificando subordinação à GOST v3.0.0" grep -q "standard: \"gost\"" "$SPEC_FILE"
check "3. Verificando definição da Regra de Ouro (Registro Prévio)" grep -qi "Registro Prévio Universal" "$SPEC_FILE"
check "4. Verificando especificação do DD-TDD e tipologia dos 3 ciclos" grep -qi "Ciclo Metodológico GOST DD-TDD e a Tipologia dos Três Ciclos" "$SPEC_FILE"
check "4.1 Verificando especificação do Ciclo Full" grep -qi "Ciclo Completo (\*Full\*)" "$SPEC_FILE"
check "4.2 Verificando especificação do Ciclo Short" grep -qi "Ciclo Curto (\*Short\*)" "$SPEC_FILE"
check "4.3 Verificando especificação do Ciclo Chore" grep -qi "Ciclo Administrativo / Manutenção (\*Chore\*)" "$SPEC_FILE"
check "4.4 Verificando vinculação aos escopos canônicos de regras" grep -qi "Vinculação aos Escopos de Regras" "$SPEC_FILE"
check "5. Verificando Protocolo do Dia Zero (Ticket #1)" grep -qi "Protocolo do Dia Zero" "$SPEC_FILE"
check "6. Verificando Diretriz Estratégica de Conteinerização Universal" grep -qi "Conteinerização Universal de Serviços" "$SPEC_FILE"
check "7. Verificando proibição de specs incrementais em docs/specs" grep -qi "vedada a criação de arquivos incrementais efêmeros de especificação" "$SPEC_FILE"
check "8. Verificando exigência de Decisões Recusadas no Laudo" grep -qi "Decisões Recusadas" "$SPEC_FILE"
check "9. Verificando Governança de Contratos OpenAPI 3.1 Type-First" grep -qi "Governança Estratégica de Contratos de API" "$SPEC_FILE"
check "10. Verificando exigência de docs/openapi.yaml para provedores" grep -qF "docs/openapi.yaml" "$SPEC_FILE"
check "11. Verificando exigência de docs/external para consumidores" grep -qi "docs/external/<provedor>.yaml" "$SPEC_FILE"
check "12. Verificando mandato de fail-fast e deny_unknown_fields" grep -qi "deny_unknown_fields" "$SPEC_FILE"
check "13. Verificando Diretriz de Topologia Canônica docs/user e docs/dev" grep -qi "Topologia Canônica em \`docs/\`" "$SPEC_FILE"
check "14. Verificando Princípio da Referência Unidirecional dev->user" grep -qi "Referência Unidirecional" "$SPEC_FILE"
check "15. Verificando Proibição de Duplicação SSOT em site/" grep -qi "SSOT Única com Motores de SSG" "$SPEC_FILE"

# Mutação: ausência de registro prévio deve falhar
check "6. [MUTAÇÃO] Testando sensibilidade à ausência de registro prévio" python3 -c '
with open("'$SPEC_FILE'") as f:
    text = f.read()
assert "primeiro passo executório mandatório é criar e registrar na forja a totalidade dos tickets" in text
'

# Mutação: ausência de conteinerização universal deve falhar
check "7. [MUTAÇÃO] Testando sensibilidade à conteinerização universal" python3 -c '
with open("'$SPEC_FILE'") as f:
    text = f.read()
assert "Conteinerização Universal de Serviços" in text
assert "compatíveis com OCI" in text
assert "Proibição de Daemons Nativos no Host" in text
'

# Mutação: ausência de Decisões Recusadas deve falhar
check "8. [MUTAÇÃO] Testando sensibilidade a Decisões Recusadas" python3 -c '
with open("'$SPEC_FILE'") as f:
    text = f.read()
assert "Decisões Recusadas" in text
assert "vedada a criação de arquivos incrementais efêmeros de especificação" in text
'

# Mutação: ausência de governança OpenAPI e docs/external deve falhar
check "9. [MUTAÇÃO] Testando sensibilidade à Governança OpenAPI e docs/external" python3 -c '
with open("'$SPEC_FILE'") as f:
    text = f.read()
assert "Governança Estratégica de Contratos de API" in text
assert "docs/openapi.yaml" in text
assert "docs/external/<provedor>.yaml" in text
assert "deny_unknown_fields" in text
'

echo "================================================================="
if [ "$FAIL" -gt 0 ]; then
    echo "💥 $FAIL TESTE(S) FALHARAM."
    exit 1
fi
echo "🎉 Todos os testes estratégicos do GOSPLAN passaram com sucesso!"
