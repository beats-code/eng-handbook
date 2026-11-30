#!/bin/sh
# Reemplaza cada {{NAME}} por su valor de values.local.env en todos los .md,
# menos en PLACEHOLDERS.md (es el registro) y en las plantillas (rutas con una carpeta o
# archivo que empieza con _, que se llenan al copiarlas). Se puede correr las veces que quieras.
set -eu
cd "$(dirname "$0")/.."

VALUES=values.local.env
if [ ! -f "$VALUES" ]; then
  echo "Falta $VALUES. Copia values.example.env a $VALUES y llénalo." >&2
  exit 1
fi

while IFS= read -r line || [ -n "$line" ]; do
  case "$line" in ''|'#'*) continue ;; esac
  name=${line%%=*}
  value=${line#*=}
  if [ -z "$value" ]; then
    echo "Sin valor, se omite: $name"
    continue
  fi
  find . -name '*.md' -not -path './.git/*' -not -path './PLACEHOLDERS.md' -not -path '*/_*' -print |
    while IFS= read -r file; do
      NAME="$name" VALUE="$value" perl -pi -e 's/\{\{\Q$ENV{NAME}\E\}\}/$ENV{VALUE}/g' "$file"
    done
done < "$VALUES"

echo "Listo. Verifica con: sh scripts/check-placeholders.sh"
