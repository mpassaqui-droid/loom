#!/bin/zsh
# Fabrique les sons de base de LOOM (web/samples/*.wav) avec LOOM lui-même :
# chaque <nom>.loom est rendu par `loom render`, puis coupé à sa durée (sox).
# Aucun son tiers : tout sort du moteur de synthèse, sous la licence MIT du dépôt.
# usage : tools/sons/fabrique.sh   (LOOM=/chemin/vers/loom pour un autre binaire)
set -e
ICI="${0:A:h}"; OUT="$ICI/../../web/samples"; LOOM="${LOOM:-loom}"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
mkdir -p "$OUT"
for f in "$ICI"/*.loom; do
  n="${f:t:r}"
  d=$(python3 -c "import json,sys;print(json.load(open('$ICI/durees.json'))['$n'])")
  bars=1; [ "$n" = amen ] && bars=2
  "$LOOM" render "$f" "$TMP/$n.wav" $bars --16 >/dev/null
  sox "$TMP/$n.wav" -r 44100 -b 16 "$OUT/$n.wav" trim 0 "$d" fade t 0 "$d" 0.01 norm -1
  echo "$n $d s"
done
