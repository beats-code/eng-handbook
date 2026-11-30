<!-- Ejemplo de ADR aceptado. Cópialo como adr/0001-adopt-engineering-handbook.md, pon tu fecha y ajusta lo que no aplique. -->

# ADR-0001: Adoptamos el Engineering Handbook como norma de ingeniería

- **Fecha:** 2026-11-29
- **Estado:** Aceptado

## Contexto

Las reglas de cómo trabajamos estaban repartidas entre wikis, hilos de chat y la memoria de cada persona. Cada equipo revisaba PRs con criterios distintos, y los agentes de IA que revisan y generan código no tenían reglas que cargar ni citar.

Consideramos tres opciones:

- **Escribir un handbook propio desde cero:** semanas de trabajo antes de tener algo útil, y sin un formato que los agentes puedan citar.
- **Seguir sin handbook escrito:** cero costo inicial, pero las mismas discusiones se repiten en cada PR y cada persona nueva aprende las reglas a fuerza de comentarios.
- **Adoptar la plantilla `beats-code/eng-handbook`:** reglas con ID estable y nivel, pensadas para personas y agentes, que se adaptan con placeholders en uno o dos días.

## Decisión

Adoptamos la plantilla como el handbook de ingeniería de {{COMPANY_NAME}}, publicado en `{{HANDBOOK_REPO}}`. Sus reglas aplican a todos los repositorios de código desde la fecha de este ADR. Las reglas propias van en archivos `.local.md`, y cambiar o bajar de nivel un DEBE pide un ADR (ADR-01).

## Consecuencias

- Las revisiones de PR citan reglas por ID, tanto de personas como de agentes, y discutir criterio se vuelve discutir una regla concreta.
- Cada repositorio de código necesita su `AGENTS.md`, plantilla de PR y `CODEOWNERS` (TPL-02); los repos existentes se adaptan en las próximas semanas.
- Hay que nombrar a un responsable del handbook que revise los cambios y decida cuándo sincronizar con la plantilla.
- Algunas reglas DEBE (CI obligatorio, protección de rama, postmortems) suman trabajo inmediato en los repos que no las cumplen.
- Si la plantilla cambia en una dirección que no nos sirve, mantener nuestras diferencias en `.local.md` tiene un costo en cada sincronización.
