# Registro de placeholders

> **Propósito:** lista única de todo lo que una empresa debe llenar para adoptar este handbook.
> **Aplica a:** quien adapta el handbook a su empresa.
> **Tipo:** agnóstico.

## Los dos tipos

- `{{VALUE}}`: un dato. Se resuelve con buscar/reemplazar en todo el repo.
- `{{FILL: instrucción}}`: contenido que alguien escribe. La instrucción dice qué y cuánto.

Reglas del registro:

- Mismo concepto, mismo nombre en todos los documentos.
- Nombres en MAYÚSCULAS_CON_GUION_BAJO, en inglés.
- Todo placeholder nuevo entra aquí en el mismo PR que lo introduce.

## Orden recomendado

1. Resuelve primero los `{{VALUE}}`: tardas minutos y desbloquean el resto. Este archivo no se toca: es el registro.

```
# Reemplaza un valor en todo el repo, menos en este registro (macOS y Linux)
grep -rlF '{{COMPANY_NAME}}' --include='*.md' . | grep -v PLACEHOLDERS.md \
  | xargs perl -pi -e 's/\{\{COMPANY_NAME\}\}/Acme/g'
```

2. Después los `{{FILL: …}}`, archivo por archivo.
3. Verifica que no quede ninguno. El comando no debe imprimir nada:

```
grep -rnE '\{\{(FILL:|[A-Z_]+\}\})' --include='*.md' . \
  | grep -v PLACEHOLDERS.md | grep -vE '\{\{(VALUE|FILL: (…|instrucción))\}\}'
```

## Placeholders `{{VALUE}}`

| Nombre | Descripción | Ejemplo | Aparece en |
|---|---|---|---|
| `{{COMPANY_NAME}}` | Nombre corto de la empresa. | Acme | README.md |
| `{{HANDBOOK_OWNER}}` | Persona o equipo que aprueba cambios al handbook. | Equipo de Plataforma | README.md |
| `{{ENGINEERING_CHANNEL}}` | Canal donde se hacen preguntas de ingeniería. | #ingenieria | README.md |
| `{{TICKET_TRACKER}}` | Prefijo o nombre del sistema de tickets. | JIRA, LIN | README.md |

## Placeholders `{{FILL: …}}`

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
| `{{APPROVED_AI_TOOLS}}` | FILL | Lista de herramientas de IA permitidas y para qué. | — | ai/ |
| `{{DATA_CLASSIFICATION}}` | FILL | Qué datos nunca pueden salir hacia una herramienta de IA. | — | ai/ |
