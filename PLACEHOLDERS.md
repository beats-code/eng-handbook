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
2. Busca cada `{{FILL` de la tabla `{{FILL …}}` y reemplázalo, llaves incluidas, por el texto que pide. Los de «En plantillas» se llenan después, en cada copia.
3. `sh scripts/check-placeholders.sh` debe decir OK.

## `{{VALUE}}`

| Nombre | Descripción | Ejemplo | Aparece en |
|---|---|---|---|
| `{{COMPANY_NAME}}` | Nombre corto de la empresa. | Acme | README.md, AGENTS.md, SYNC.md, standards/_stack-template/conventions.md, templates/_repo/AGENTS.md, adr/_example-adoption.md |
| `{{HANDBOOK_OWNER}}` | Persona o equipo que aprueba cambios al handbook. | Equipo de Plataforma | README.md, SYNC.md |
| `{{HANDBOOK_REPO}}` | Repositorio de GitHub con la copia del handbook de la empresa. | acme/eng-handbook | AGENTS.md, templates/_repo/AGENTS.md, templates/_repo/.github/pull_request_template.md, adr/_example-adoption.md |
| `{{ENGINEERING_CHANNEL}}` | Canal donde se hacen preguntas de ingeniería. | #ingenieria | README.md |
| `{{TICKET_TRACKER}}` | Prefijo o nombre del sistema de tickets. | JIRA, LIN | README.md, process/pull-requests.md, templates/_repo/.github/pull_request_template.md |
| `{{MAIN_BRANCH}}` | Rama de producción: la última etapa del camino de release. | main | process/pull-requests.md, process/releases.md, templates/README.md |
| `{{PR_MIN_APPROVALS}}` | Aprobaciones humanas necesarias para mergear; 0 si no hay segundo revisor (PR-07). | 1 | process/pull-requests.md |
| `{{PR_MAX_LINES}}` | Tamaño máximo recomendado de un PR, en líneas cambiadas. | 400 | process/pull-requests.md |
| `{{FIRST_REVIEW_SLA}}` | Plazo para la primera respuesta a un PR. | 1 día hábil | process/code-review.md |
| `{{POST_DEPLOY_WATCH_MINUTES}}` | Minutos de vigilancia después de desplegar. | 30 | process/releases.md |
| `{{INCIDENT_CHANNEL}}` | Canal donde se declara y coordina un incidente. | #incidentes | process/incidents.md |
| `{{POSTMORTEM_DEADLINE}}` | Plazo para publicar el postmortem de un SEV1 o SEV2. | 5 días hábiles | process/incidents.md |
| `{{CODE_LANGUAGE}}` | Idioma de los identificadores en el código. | inglés | standards/general/naming.md |
| `{{AGENT_MAX_RETRIES}}` | Intentos fallidos tras los que un agente se detiene y pregunta. | 2 | ai/agent-roles.md |
| `{{ADR_APPROVERS}}` | Quién aprueba un ADR para que pase a Aceptado. | El tech lead del área y uno de otro equipo | adr/README.md |

## `{{FILL …}}`

| Nombre | Qué escribir | Ejemplo | Aparece en |
|---|---|---|---|
| `{{FILL RELEASE_PATH: …}}` | Por qué ramas pasa un cambio hasta producción, a qué entorno despliega cada una, quién mergea y el camino de un hotfix. Máximo 5 líneas. | «PR a `staging` → despliega a staging. PR de `staging` a `main` (lo mergea el dueño) → producción. Hotfix: PR a `main` y después a `staging`.» | process/releases.md |
| `{{FILL ROLLBACK_PROCEDURE: …}}` | Pasos para revertir un release, con el comando o botón exacto. Máximo 5 pasos. | «1. En GitHub Actions, abre el workflow `deploy`. 2. Run workflow con el tag anterior…» | process/releases.md |
| `{{FILL RELEASE_FREEZE: …}}` | Cuándo no se despliega a producción y quién autoriza excepciones. 1 a 3 líneas. | «Viernes desde las 15:00 y fines de semana. Excepciones: el CTO.» | process/releases.md |
| `{{FILL INCIDENT_PAGING: …}}` | Cómo llamar a la guardia y a quién escalar si no responde. 2 a 3 líneas. | «`/pd trigger` en Slack. Si no responde en 10 min, llama al lead de plataforma.» | process/incidents.md |
| `{{FILL APPROVED_AI_TOOLS: …}}` | Herramientas de IA permitidas, para qué se usa cada una y con qué cuenta. Una línea por herramienta. | «Claude Code (cuenta de empresa): generar y revisar código.» | ai/guardrails.md |
| `{{FILL DATA_CLASSIFICATION: …}}` | Datos que no se envían a ninguna herramienta de IA y cuáles solo a algunas. Máximo 6 líneas. | «Nunca: datos personales de clientes, credenciales. Solo a Claude Code: logs anonimizados.» | ai/guardrails.md |
| `{{FILL SENSITIVE_AREAS: …}}` | Rutas o módulos que siempre requieren revisión humana experta. | «`auth/`, `billing/`, `migrations/`, `infra/`» | ai/guardrails.md |

## En plantillas

Las carpetas y archivos que empiezan con `_` son plantillas. Sus `{{VALUE}}` se resuelven al adoptar el handbook, pero sus `FILL` se llenan en cada copia, y `check-placeholders.sh` no los marca como pendientes mientras sigan en la plantilla.

- `STACK_`: al crear `standards/<stack>/` y `templates/<stack>/`.
- `SCAFFOLD_`: al crear `templates/<stack>/`.
- `ADR_`: en cada ADR nuevo (ver `adr/README.md`).
- `REPO_`: al copiar `templates/_repo/` a un repositorio de código (TPL-02).

| Nombre | Qué escribir | Ejemplo | Aparece en |
|---|---|---|---|
| `{{FILL STACK_NAME: …}}` | Nombre del stack. | TypeScript (Node.js) | standards/_stack-template/conventions.md, templates/_stack-template/scaffold.md |
| `{{FILL STACK_FORMATTER: …}}` | Herramienta de formato y comando. 1 línea. | «Prettier: `npm run format`» | standards/_stack-template/conventions.md |
| `{{FILL STACK_LINTER: …}}` | Linter, configuración y comando. 1 línea. | «ESLint, `eslint.config.js`, `npm run lint`» | standards/_stack-template/conventions.md |
| `{{FILL STACK_TESTS: …}}` | Framework de tests, ubicación y comando. 1 a 2 líneas. | «Vitest, `*.test.ts` junto al código, `npm test`» | standards/_stack-template/conventions.md |
| `{{FILL STACK_DEPENDENCIES: …}}` | Gestor de paquetes y lockfile. 1 línea. | «pnpm, `pnpm-lock.yaml`» | standards/_stack-template/conventions.md |
| `{{FILL STACK_ERRORS: …}}` | Mecanismo de errores, con ejemplo ✅ y ❌ de 3 líneas. | Excepciones con `cause` | standards/_stack-template/conventions.md |
| `{{FILL STACK_LOGGING: …}}` | Librería de logging e id de correlación, con ejemplo de 2 líneas. | pino con `logger.child({ requestId })` | standards/_stack-template/conventions.md |
| `{{FILL STACK_RULES: …}}` | Hasta 5 reglas propias del stack, o borrar la sección. | — | standards/_stack-template/conventions.md |
| `{{FILL ADR_TITLE: …}}` | La decisión en una frase, en presente. | «Usamos PostgreSQL como base de datos principal» | adr/_template.md |
| `{{FILL ADR_DATE: …}}` | Fecha de propuesta; al aceptarse, la de aceptación. | 2026-03-14 | adr/_template.md |
| `{{FILL ADR_STATUS: …}}` | Estado del ADR. | Propuesto | adr/_template.md |
| `{{FILL ADR_CONTEXT: …}}` | Problema, restricciones y alternativas descartadas. 1 a 3 párrafos. | — | adr/_template.md |
| `{{FILL ADR_DECISION: …}}` | Qué se decidió, en voz activa. 1 párrafo. | «Usamos PostgreSQL 16 para todos los servicios nuevos.» | adr/_template.md |
| `{{FILL ADR_CONSEQUENCES: …}}` | Qué se facilita, qué se complica y qué hay que hacer. 3 a 6 puntos. | — | adr/_template.md |
| `{{FILL SCAFFOLD_CREATE: …}}` | Cómo crear un repo de este stack. Máximo 3 pasos. | «`gh repo create acme/nuevo --template acme/template-typescript --private`» | templates/_stack-template/scaffold.md |
| `{{FILL SCAFFOLD_TREE: …}}` | Árbol de carpetas comentado. Máximo 20 líneas. | `src/`, `tests/`, `.github/workflows/` | templates/_stack-template/scaffold.md |
| `{{FILL SCAFFOLD_TASKS: …}}` | Tabla con el comando de setup, dev, test, lint y format. | `test` → `npm run test` | templates/_stack-template/scaffold.md |
| `{{FILL SCAFFOLD_EXTRA_FILES: …}}` | Otros archivos que el stack siempre trae, o borrar el párrafo. | `tsconfig.json`: configuración del compilador | templates/_stack-template/scaffold.md |
| `{{FILL REPO_STACK: …}}` | Carpeta del stack del repo en el handbook. | typescript | templates/_repo/AGENTS.md |
| `{{FILL REPO_PURPOSE: …}}` | Qué hace el repo, en una frase. | «API de facturación.» | templates/_repo/AGENTS.md |
| `{{FILL REPO_COMMANDS: …}}` | Comandos de setup, dev, test, lint y format del repo. | `npm run test` | templates/_repo/AGENTS.md |
| `{{FILL REPO_SENSITIVE_AREAS: …}}` | Rutas del repo que requieren revisión de su CODEOWNER. | `src/auth/`, `migrations/` | templates/_repo/AGENTS.md |
| `{{FILL REPO_CODEOWNERS: …}}` | Una línea por ruta con su equipo de GitHub; la regla general primero. | `/auth/ @acme/seguridad` | templates/_repo/.github/CODEOWNERS |
