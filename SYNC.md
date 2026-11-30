# Sincronizar con la plantilla

> **Propósito:** traer mejoras de la plantilla cuando quieras, sin perder lo que escribió tu empresa.
> **Aplica a:** {{HANDBOOK_OWNER}}, que mantiene la copia de {{COMPANY_NAME}}.
> **Tipo:** agnóstico.

Sincronizar es opcional. Tu copia funciona igual si nunca lo haces.

## Qué es de quién

- **De tu empresa** (la plantilla nunca los crea ni los toca): `values.local.env`, `*.local.md`, `standards/<stack>/`, `templates/<stack>/`, `architecture/`, `domain/` y los ADR numerados en `adr/`.
- **De la plantilla:** todo lo demás. Ahí solo cambias placeholders. Conserva `LICENSE`, `scripts/LICENSE` y la línea de licencia al final del README: la licencia pide citar la fuente.

## Primera vez

```
git clone https://github.com/beats-code/eng-handbook.git
cd eng-handbook
git remote rename origin upstream
gh repo create <tu-org>/eng-handbook --private --source . --push
```

No uses «Use this template» de GitHub: crea un historial nuevo y cada sincronización choca en todos los archivos.

## Cada vez que quieras sincronizar

```
git fetch upstream
git switch -c sync/upstream main
git merge upstream/main
sh scripts/apply-values.sh && git commit -am "Resuelve placeholders tras sincronizar"
sh scripts/check-placeholders.sh
git push -u origin sync/upstream && gh pr create --fill
```

Qué esperar:

- **Placeholders nuevos:** `check-placeholders.sh` los lista. Si es un valor, cópialo de `values.example.env` a `values.local.env` y vuelve a aplicar. Si es un `FILL`, escríbelo.
- **Conflictos:** solo aparecen donde escribiste un valor o un `FILL` y la plantilla cambió esa zona. Quédate con la redacción nueva y vuelve a poner tu texto. No resuelvas aceptando todo lo de la plantilla: borrarías tu contenido.
- **Reglas en desuso:** si un `.local.md` reemplazaba una regla que ahora está `DEPRECATED`, revisa si tu regla sigue teniendo sentido.

## Proponer mejoras a la plantilla

Abre un issue o PR en `beats-code/eng-handbook`. Solo lo que sirva a cualquier empresa, sin datos de la tuya.

## Para quien mantiene la plantilla

- Nunca crea archivos de la lista «De tu empresa».
- Cada `{{FILL NAME: …}}` va en su propio párrafo, para que un conflicto no arrastre texto ajeno.
- Nunca reutiliza un ID ni cambia el significado de un placeholder: crea uno nuevo.
- CI corre `sh scripts/check-placeholders.sh --registry` y `sh scripts/check-rules.sh` en cada PR.
