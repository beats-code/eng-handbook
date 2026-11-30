# Registro de placeholders

> **Propósito:** lista única de todo lo que una empresa debe llenar para adoptar este handbook.
> **Aplica a:** quien adapta el handbook a su empresa.
> **Tipo:** agnóstico.

## Los dos tipos

- `{{VALUE}}`: un dato (nombre, canal, número). Se resuelve con `scripts/apply-values.sh` desde `values.local.env`.
- `{{FILL NAME: instrucción}}`: contenido que alguien escribe. La instrucción dice qué y cuánto.

Reglas del registro:

- Nombres en inglés, en MAYÚSCULAS_CON_GUION_BAJO. Mismo concepto, mismo nombre en todos los documentos.
- Todo placeholder nuevo entra aquí en el mismo PR que lo introduce, con todos los archivos donde aparece. Si es `VALUE`, también entra en `values.example.env`.
- Este archivo no se resuelve: es el registro, y los scripts lo ignoran.

## Cómo resolverlos

1. `cp values.example.env values.local.env`, llena cada línea y corre `sh scripts/apply-values.sh`. Puedes correrlo las veces que quieras.
2. Busca cada `{{FILL` de la tabla de abajo y reemplázalo, llaves incluidas, por el texto que pide.
3. `sh scripts/check-placeholders.sh` debe decir OK.

## `{{VALUE}}`

| Nombre | Descripción | Ejemplo | Aparece en |
|---|---|---|---|
| `{{COMPANY_NAME}}` | Nombre corto de la empresa. | Acme | README.md, AGENTS.md, SYNC.md |
| `{{HANDBOOK_OWNER}}` | Persona o equipo que aprueba cambios al handbook. | Equipo de Plataforma | README.md, SYNC.md |
| `{{HANDBOOK_REPO}}` | Repositorio de GitHub con la copia del handbook de la empresa. | acme/eng-handbook | AGENTS.md |
| `{{ENGINEERING_CHANNEL}}` | Canal donde se hacen preguntas de ingeniería. | #ingenieria | README.md |
| `{{TICKET_TRACKER}}` | Prefijo o nombre del sistema de tickets. | JIRA, LIN | README.md |

## `{{FILL …}}`

Ninguno todavía. Los primeros llegan con `process/` y `ai/`.

## Previstos

Se confirman (y pasan a las tablas de arriba) cuando se escriba la sección que los usa.

| Nombre | Tipo | Descripción | Ejemplo | Sección |
|---|---|---|---|---|
| `{{PRIMARY_STACK}}` | VALUE | Stack principal de la empresa. | TypeScript + Node | standards/, templates/ |
| `{{MAIN_BRANCH}}` | VALUE | Rama de integración. | main | process/ |
| `{{PR_MIN_APPROVALS}}` | VALUE | Aprobaciones necesarias para mergear. | 1 | process/ |
| `{{FIRST_REVIEW_SLA}}` | VALUE | Plazo para la primera revisión de un PR. | 1 día hábil | process/ |
| `{{INCIDENT_CHANNEL}}` | VALUE | Canal donde se coordina un incidente. | #incidentes | process/ |
| `{{FILL APPROVED_AI_TOOLS: …}}` | FILL | Lista de herramientas de IA permitidas y para qué. | — | ai/ |
| `{{FILL DATA_CLASSIFICATION: …}}` | FILL | Qué datos nunca pueden salir hacia una herramienta de IA. | — | ai/ |
