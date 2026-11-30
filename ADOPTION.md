# Adoptar el handbook

> **Propósito:** pasos para tener tu copia del handbook lista para usar, en 1 a 2 días.
> **Aplica a:** quien adapta el handbook a su empresa.
> **Tipo:** agnóstico.

## Día 1: tu copia y tus datos

1. Crea tu copia como dice `SYNC.md` («Primera vez»).
2. Copia `values.example.env` a `values.local.env` y llénalo; cada línea trae su descripción y un ejemplo. Después corre `sh scripts/apply-values.sh`.
3. Escribe cada `{{FILL NAME: …}}` de la tabla `{{FILL …}}` de `PLACEHOLDERS.md`. La instrucción de cada uno dice qué escribir y cuánto. Los de «En plantillas» se llenan después, en cada copia.
4. Registra la adopción como tu primer ADR: copia `adr/_example-adoption.md` a `adr/0001-adopt-engineering-handbook.md`, pon tu fecha y ajusta lo que no aplique.

## Día 2: stacks y repositorios

5. Por cada stack, copia `standards/_stack-template/` a `standards/<stack>/` y `templates/_stack-template/` a `templates/<stack>/`, y llénalas. Los pasos están en `standards/_stack-template/README.md`.
6. En cada repositorio de código, copia los archivos de `templates/_repo/` y llena sus `FILL` (TPL-02). Protege la rama de producción y las del camino de release (TPL-04).

## Verifica

7. Corre `sh scripts/check-placeholders.sh` y `sh scripts/check-rules.sh`: ambos deben decir OK. El workflow de `.github/` los corre en cada PR.

Si algún paso te llevó mucho más de lo esperado, abre un issue en `beats-code/eng-handbook`: es justo lo que la plantilla tiene que mejorar.
