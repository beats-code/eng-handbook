# Scaffold de {{FILL STACK_NAME: nombre del stack, ej. «TypeScript (Node.js)»}}

> **Propósito:** cómo se crea y cómo se ve un repo nuevo de este stack.
> **Aplica a:** quien crea un repositorio de este stack, sea persona o agente de IA.
> **Tipo:** por stack. Cumple `templates/README.md`.

## Cómo crear un repo nuevo

{{FILL SCAFFOLD_CREATE: comando o pasos para crear el repo, idealmente desde un repositorio plantilla de GitHub, ej. «`gh repo create acme/nuevo --template acme/template-typescript --private`»; máximo 3 pasos.}}

Después copia los archivos de `templates/_repo/` y llénalos (TPL-02).

## Estructura

{{FILL SCAFFOLD_TREE: árbol de carpetas de un repo nuevo de este stack, en un bloque de código, con un comentario corto por carpeta; máximo 20 líneas.}}

## Tareas

{{FILL SCAFFOLD_TASKS: comando de cada tarea estándar (setup, dev, test, lint, format) en una tabla «Tarea | Comando»; ver TPL-06.}}

## Archivos que trae

Todo repo de este stack trae, además de los de `templates/_repo/`:

- `README.md` con lo que pide TPL-03.
- Un workflow de CI que corre formato, lint y tests (TPL-04).
- `.env.example` y `.gitignore` con `.env` (TPL-05).
- El lockfile del gestor de dependencias (ver los estándares del stack).

{{FILL SCAFFOLD_EXTRA_FILES: otros archivos que este stack siempre trae y para qué sirve cada uno; una línea por archivo, o borra este párrafo si no hay.}}
