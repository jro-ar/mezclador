#!/bin/sh
# Pone un número de versión nuevo y publica. Uso: sh publicar.sh "qué cambió"
set -e
V=$(date +%Y%m%d%H%M%S)
sed -i "s/<html lang=\"es\" data-v=\"[0-9]*\">/<html lang=\"es\" data-v=\"$V\">/" index.html
printf '{"v":"%s"}\n' "$V" > version.json
git add -A && git commit -qm "$1" && git push
