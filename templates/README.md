# Templates

> **Propósito:** qué trae todo repositorio de código nuevo y cómo se crea a partir de las plantillas.
> **Aplica a:** quien crea un repositorio de código, sea persona o agente de IA.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `TPL`

| Ruta | Qué es |
|---|---|
| `_repo/` | Archivos comunes que se copian a todo repo: `AGENTS.md`, `CLAUDE.md`, plantilla de PR y `CODEOWNERS`. |
| `_stack-template/` | Plantilla para documentar el scaffold de un stack. Se copia a `templates/<stack>/`. |

### TPL-01 · DEBE
**Crea cada repo nuevo desde el scaffold de su stack, nunca desde cero ni copiando otro repo.**
Por qué: copiar un repo existente arrastra deudas y configuraciones que nadie recuerda.
- ✅ Sigues `templates/<stack>/scaffold.md`, que apunta al repositorio plantilla de GitHub del stack.
- ❌ Clonas el último proyecto y borras lo que «sobra».

### TPL-02 · DEBE
**Copia los archivos de `_repo/` y llena sus `{{FILL …}}` antes del primer PR.**
Por qué: sin `AGENTS.md`, los agentes no conocen las reglas; sin `CODEOWNERS`, nadie protege las áreas sensibles.
- ✅ El primer commit trae `AGENTS.md`, `CLAUDE.md`, `.github/pull_request_template.md` y `.github/CODEOWNERS` completos.
- ❌ Un `CODEOWNERS` vacío «para después».

### TPL-03 · DEBE
**Incluye un README que diga qué hace el repo, quién es su dueño y cómo levantarlo y probarlo.**
Por qué: la primera hora de alguien nuevo no debería depender de preguntar.
- ✅ Con tres comandos del README, el proyecto corre y pasa los tests en local.
- ❌ «Pregúntale a Marta cómo se levanta.»

### TPL-04 · DEBE
**Configura CI para que corra formato, lint y tests en cada PR, y protege `{{MAIN_BRANCH}}` y las ramas del camino de release (REL-01) desde el primer día.**
Por qué: agregar los checks después obliga a arreglar meses de deuda de una vez.
- ✅ El primer PR del repo ya pasa por los checks obligatorios.
- ❌ Activar CI cuando el repo ya tiene 200 commits.

### TPL-05 · DEBE
**Lee la configuración de variables de entorno y versiona un `.env.example` sin valores reales.**
Por qué: la configuración en el código acaba con secretos en el repositorio.
- ✅ `.env.example` con `DATABASE_URL=` vacío, y `.env` en `.gitignore`.
- ❌ Un `config.prod.json` con credenciales commiteado.

### TPL-06 · DEBERÍA
**Usa los mismos nombres de tareas en todos los stacks: `setup`, `dev`, `test`, `lint` y `format`.**
Por qué: cambiar de repo no debería obligarte a aprender comandos nuevos.
- ✅ `make test` o `npm run test`, según el stack, hacen lo mismo en cualquier repo.
- ❌ `npm run spec` en un repo y `./run_tests.sh` en otro.
