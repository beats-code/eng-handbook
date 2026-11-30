# Registro de placeholders

> **Propósito:** lista única de todo lo que una empresa debe llenar para adoptar este handbook.
> **Aplica a:** quien adapta el handbook a su empresa.
> **Tipo:** agnóstico.

## Los dos tipos

- `{{VALOR}}`: un dato. Se resuelve con buscar/reemplazar en todo el repo.
- `{{COMPLETAR: instrucción}}`: contenido que alguien escribe. La instrucción dice qué y cuánto.

Reglas del registro:

- Mismo concepto, mismo nombre en todos los documentos.
- Nombres en MAYÚSCULAS_CON_GUION_BAJO, en español, sin tildes.
- Todo placeholder nuevo entra aquí en el mismo PR que lo introduce.

## Orden recomendado

1. Resuelve primero los `{{VALOR}}`: tardas minutos y desbloquean el resto. Este archivo no se toca: es el registro.

```
# Reemplaza un valor en todo el repo, menos en este registro (macOS y Linux)
grep -rlF '{{NOMBRE_EMPRESA}}' --include='*.md' . | grep -v PLACEHOLDERS.md \
  | xargs perl -pi -e 's/\{\{NOMBRE_EMPRESA\}\}/Acme/g'
```

2. Después los `{{COMPLETAR: …}}`, archivo por archivo.
3. Verifica que no quede ninguno. El comando no debe imprimir nada:

```
grep -rnE '\{\{(COMPLETAR:|[A-Z_]+\}\})' --include='*.md' . \
  | grep -v PLACEHOLDERS.md | grep -vE '\{\{(VALOR|COMPLETAR: (…|instrucción))\}\}'
```

## Placeholders `{{VALOR}}`

| Nombre | Descripción | Ejemplo | Aparece en |
|---|---|---|---|
| `{{NOMBRE_EMPRESA}}` | Nombre corto de la empresa. | Acme | README.md |
| `{{RESPONSABLE_HANDBOOK}}` | Persona o equipo que aprueba cambios al handbook. | Equipo de Plataforma | README.md |
| `{{CANAL_INGENIERIA}}` | Canal donde se hacen preguntas de ingeniería. | #ingenieria | README.md |
| `{{HERRAMIENTA_TICKETS}}` | Prefijo o nombre del sistema de tickets. | JIRA, LIN | README.md |

## Placeholders `{{COMPLETAR: …}}`

Ninguno todavía. Los primeros llegan con `process/` y `ai/`.

## Previstos

Se confirman (y pasan a las tablas de arriba) cuando se escriba la sección que los usa.

| Nombre | Tipo | Descripción | Ejemplo | Sección |
|---|---|---|---|---|
| `{{STACK_PRINCIPAL}}` | VALOR | Stack principal de la empresa. | TypeScript + Node | standards/, templates/ |
| `{{RAMA_PRINCIPAL}}` | VALOR | Rama de integración. | main | process/ |
| `{{MIN_APROBACIONES_PR}}` | VALOR | Aprobaciones necesarias para mergear. | 1 | process/ |
| `{{TIEMPO_MAX_REVISION}}` | VALOR | Plazo para la primera revisión de un PR. | 1 día hábil | process/ |
| `{{CANAL_INCIDENTES}}` | VALOR | Canal donde se coordina un incidente. | #incidentes | process/ |
| `{{HERRAMIENTAS_IA_APROBADAS}}` | COMPLETAR | Lista de herramientas de IA permitidas y para qué. | — | ai/ |
| `{{CLASIFICACION_DATOS}}` | COMPLETAR | Qué datos nunca pueden salir hacia una herramienta de IA. | — | ai/ |
