#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "=== [TEST] Auditoria do Catálogo versions.json e Cascata GOSPLAN 1.3.0 (#55, lumen/gost#106) ==="

python3 -c '
import json, os, re

root = "'"$ROOT_DIR"'"
with open(os.path.join(root, "SPEC.md"), "r", encoding="utf-8") as f:
    spec = f.read()
assert "version: \"1.3.0\"" in spec, "SPEC.md deve declarar version 1.3.0"
assert "base_url: \"https://gost.2lp.in/3.3.0/\"" in spec, "SPEC.md deve herdar GOST 3.3.0"

vjson = os.path.join(root, "site", "versions.json")
assert os.path.isfile(vjson), "site/versions.json ausente"
with open(vjson, "r", encoding="utf-8") as f:
    cat = json.load(f)
assert cat.get("standard") == "gosplan"
assert cat.get("tier") == "strategic"
assert cat.get("latest") == "1.3.0"
assert "1.0.0" in cat.get("versions", []) and "1.1.0" in cat.get("versions", []) and "1.2.0" in cat.get("versions", []) and "1.3.0" in cat.get("versions", [])

for ver in ["1.0.0", "1.1.0", "1.2.0", "1.3.0"]:
    for fname in ["RULES.md", "RULES.toml"]:
        assert os.path.isfile(os.path.join(root, "site", ver, fname)), f"site/{ver}/{fname} ausente"
assert os.path.isfile(os.path.join(root, "site", "1.3.0", "UPGRADE.md")), "site/1.3.0/UPGRADE.md ausente"

unversioned_re = re.compile(r"https://(gost|gosplan|kollontai|lilya)\.2lp\.in(?:/profile\.md)?(?=[)\"\x27\s<]|$)")
for rel in ["SPEC.md", "README.md", "site/index.html"]:
    with open(os.path.join(root, rel), "r", encoding="utf-8") as f:
        content = f.read()
    matches = unversioned_re.findall(content)
    assert not matches, f"Links normativos sem versão em {rel}: {matches}"
'

# Mutação: detectar link não-versionado
python3 -c '
import re
unversioned_re = re.compile(r"https://(gost|gosplan|kollontai|lilya)\.2lp\.in(?:/profile\.md)?(?=[)\"\x27\s<]|$)")
assert unversioned_re.search("base_url: \"https://gost.2lp.in\"")
assert not unversioned_re.search("base_url: \"https://gost.2lp.in/3.3.0/\"")
'
echo "✔ Catálogo, cascata e links versionados do GOSPLAN 1.3.0 aprovados!"
