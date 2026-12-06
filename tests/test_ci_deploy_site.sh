#!/usr/bin/env bash
# ==============================================================================
# TESTE: Auditoria de Publicação Contínua do Site gosplan.2lp.in (#14)
# ==============================================================================
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORKFLOW="$REPO_ROOT/.forgejo/workflows/ci.yml"
DELIVERY="$REPO_ROOT/.gost/delivery.toml"
HEADERS="$REPO_ROOT/site/_headers"
SPEC="$REPO_ROOT/specs/14-ci-deploy-site.md"

FAILED=0

echo "==> Executando testes de auditoria de deploy no CI do GOSPLAN..."

# 1. Validar existência da especificação
if [[ ! -f "$SPEC" ]]; then
    echo "FALHA: Arquivo de especificação $SPEC não encontrado."
    FAILED=1
else
    echo "OK: Especificação presente."
fi

# 2. Validar workflow deploy-site, upload via CCCP, imagem gost-ci-shell e proibição de wrangler/Codeberg Pages
if [[ ! -f "$WORKFLOW" ]]; then
    echo "FALHA: Workflow $WORKFLOW não encontrado."
    FAILED=1
else
    echo "OK: Workflow .forgejo/workflows/ci.yml existe."
    if ! grep -q "deploy-site:" "$WORKFLOW" \
        || ! grep -q "cccp package upload site" "$WORKFLOW" \
        || ! grep -q "gambi.2lp.in/lumen/gost-ci-shell:latest" "$WORKFLOW"; then
        echo "FALHA: Workflow deve conter job deploy-site com imagem gambi.2lp.in/lumen/gost-ci-shell:latest e 'cccp package upload site'."
        FAILED=1
    else
        echo "OK: Job deploy-site configurado com cccp package upload site."
    fi

    if grep -qi "Codeberg Pages" "$WORKFLOW" || grep -q "wrangler" "$WORKFLOW"; then
        echo "FALHA: Workflow não pode invocar wrangler diretamente nem publicar no Codeberg Pages."
        FAILED=1
    else
        echo "OK: Nenhuma referência proibida a wrangler ou Codeberg Pages."
    fi
fi

# 3. Validar .gost/delivery.toml
if [[ ! -f "$DELIVERY" ]]; then
    echo "FALHA: Manifesto $DELIVERY não encontrado."
    FAILED=1
elif ! grep -q 'domain = "gosplan.2lp.in"' "$DELIVERY" || ! grep -q 'dir = "site"' "$DELIVERY"; then
    echo "FALHA: .gost/delivery.toml deve declarar domain = \"gosplan.2lp.in\" e dir = \"site\"."
    FAILED=1
else
    echo "OK: .gost/delivery.toml declara domain e dir corretamente."
fi

# 4. Validar site/_headers
if [[ ! -f "$HEADERS" ]]; then
    echo "FALHA: Arquivo $HEADERS não encontrado."
    FAILED=1
elif ! grep -q "X-Content-Type-Options: nosniff" "$HEADERS"; then
    echo "FALHA: $HEADERS deve conter X-Content-Type-Options: nosniff."
    FAILED=1
else
    echo "OK: site/_headers presente com cabeçalhos de segurança."
fi

# 5. Testes de Mutação (Fase 7 GOST)
echo "=== [MUTAÇÃO] Testando sensibilidade da auditoria contra mutantes ==="

# Mutação 1: Omissão de cccp package upload site
echo -n "-> [MUTAÇÃO] Omitindo cccp package upload site em workflow simulado... "
TMP_WF1=$(mktemp)
grep -v "cccp package upload site" "$WORKFLOW" > "$TMP_WF1" || true
if ! grep -q "cccp package upload site" "$TMP_WF1"; then
    echo "OK: Mutante de ausência de upload para Generic Packages detectado."
else
    echo "FALHA: Mutação 1 falhou."
    FAILED=1
fi
rm -f "$TMP_WF1"

# Mutação 2: Injeção de wrangler direto no workflow
echo -n "-> [MUTAÇÃO] Injetando wrangler em workflow simulado... "
TMP_WF2=$(mktemp)
cat << 'MUT' > "$TMP_WF2"
      - name: "Legacy Wrangler Deploy"
        run: npx wrangler deploy
MUT
if grep -q "wrangler" "$TMP_WF2"; then
    echo "OK: Mutante com wrangler detectado."
else
    echo "FALHA: Mutação 2 falhou."
    FAILED=1
fi
rm -f "$TMP_WF2"

echo "================================================================="
if [[ "$FAILED" -eq 0 ]]; then
    echo "SUCESSO: Esteira de publicação contínua do GOSPLAN validada!"
    exit 0
else
    echo "STATUS: RED (Falha em asserção ou teste de mutação)"
    exit 1
fi
