#!/bin/sh
# Uso:
#   sh scripts/check-placeholders.sh             Empresa: falla si queda algún placeholder sin resolver.
#   sh scripts/check-placeholders.sh --registry  Plantilla: falla si un placeholder usado no está bien
#                                                registrado en PLACEHOLDERS.md y values.example.env.
set -eu
cd "$(dirname "$0")/.."

# Imprime "archivo<TAB>TIPO<TAB>NOMBRE" por cada placeholder en los .md y CODEOWNERS (menos el registro).
# VALUE y NAME se ignoran: son los nombres de ejemplo con que se explica el formato.
# Con "all" incluye las plantillas (rutas con algo que empieza con _); si no, las salta.
scan() {
  find . \( -name '*.md' -o -name CODEOWNERS \) -not -path './.git/*' -not -path './PLACEHOLDERS.md' -print | sed 's|^\./||' | sort |
    { if [ "${1:-}" = all ]; then cat; else grep -vE '(^|/)_' || true; fi; } |
    while IFS= read -r file; do
      perl -ne '
        while (/\{\{(?:FILL ([A-Z0-9_]+):[^}]*|([A-Z0-9_]+))\}\}/g) {
          my ($type, $name) = defined $1 ? ("FILL", $1) : ("VALUE", $2);
          next if $name =~ /^(VALUE|NAME)$/;
          print "$ARGV\t$type\t$name\n";
        }' "$file"
    done | sort -u
}

TAB=$(printf '\t')

if [ "${1:-}" = "--registry" ]; then
  errors=$(scan all | while IFS="$TAB" read -r file type name; do
    if [ "$type" = FILL ]; then pattern="{{FILL $name:"; else pattern="{{$name}}"; fi
    row=$(grep -F "$pattern" PLACEHOLDERS.md | grep '^|' || true)
    if [ -z "$row" ]; then
      echo "No registrado en PLACEHOLDERS.md: $pattern (usado en $file)"
      continue
    fi
    if ! printf "%s\n" "$row" | grep -qF "$file"; then
      echo "PLACEHOLDERS.md: falta $file en «Aparece en» de $pattern"
    fi
    if [ "$type" = VALUE ] && ! grep -q "^$name=" values.example.env; then
      echo "Falta $name en values.example.env"
    fi
  done)
  if [ -n "$errors" ]; then printf '%s\n' "$errors"; exit 1; fi
  echo "OK: registro completo."
  exit 0
fi

pending=$(scan)
if [ -n "$pending" ]; then
  echo "Placeholders sin resolver (archivo, tipo, nombre):"
  printf '%s\n' "$pending"
  exit 1
fi
echo "OK: no quedan placeholders."
