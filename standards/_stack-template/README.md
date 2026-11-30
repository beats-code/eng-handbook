# Plantilla de estándares por stack

> **Propósito:** cómo crear los estándares de un stack nuevo a partir de esta plantilla.
> **Aplica a:** quien define los estándares de un lenguaje o framework en la empresa.
> **Tipo:** plantilla.

Esta carpeta no se edita: se copia. Sus `{{VALUE}}` se resuelven al adoptar el handbook; sus `{{FILL …}}` se llenan en la copia. `check-placeholders.sh` no marca como pendientes las rutas que empiezan con `_`.

## Pasos

1. Copia la carpeta con el nombre del stack, en minúsculas:

   ```
   cp -R standards/_stack-template standards/typescript
   rm standards/typescript/README.md
   ```

2. En `conventions.md`, reemplaza el prefijo `STK` por uno propio de 2 a 4 letras (`TS`, `PY`, `GO`). `check-rules.sh` falla si queda algún `STK` fuera de la plantilla o si dos stacks usan el mismo ID.
3. Llena cada `{{FILL STACK_…}}`. La instrucción dice qué y cuánto.
4. Borra las reglas que no apliquen a tu stack antes de publicar. Como todavía no se usaron, no hace falta marcarlas `DEPRECATED`.
5. Corre `sh scripts/apply-values.sh`, `sh scripts/check-placeholders.sh` y `sh scripts/check-rules.sh`.

## Qué va en un estándar de stack

- Lo que concreta `standards/general/` para ese lenguaje: herramientas, mecanismo de errores, librería de logs.
- Reglas que solo tienen sentido en ese stack.

## Qué no va

- Reglas que valen para cualquier lenguaje: proponlas en `standards/general/`.
- Decisiones de arquitectura: van en un ADR.
- Guías de instalación o tutoriales: van en el README del repositorio de código.

Si una regla del stack contradice una general, dilo en la regla: «Reemplaza NAM-07». Si solo la aterriza, di «Concreta ERR-01».
