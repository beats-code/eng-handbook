# Estándares de {{FILL STACK_NAME: nombre del stack, ej. «TypeScript (Node.js)»}}

> **Propósito:** cómo se escribe código de este stack en {{COMPANY_NAME}}.
> **Aplica a:** todo el código de este stack, escrito por personas o por agentes de IA.
> **Tipo:** por stack. Concreta `standards/general/`; no la contradice salvo que una regla diga «Reemplaza».
> **Prefijo de IDs:** `STK`

### STK-01 · DEBE
**Formatea con la herramienta del stack; CI rechaza código sin formatear.**
Por qué: el formato automático elimina una discusión entera del review.

{{FILL STACK_FORMATTER: herramienta de formato y comando para correrla, ej. «Prettier: `npm run format`»; 1 línea.}}

- ✅ CI falla si el formateador cambiaría algún archivo.
- ❌ Comentarios de review sobre indentación o comillas.

### STK-02 · DEBE
**Pasa el linter sin errores. Una excepción va en una línea y con su motivo.**
Por qué: una regla desactivada sin explicación es una regla que ya nadie cumple.

{{FILL STACK_LINTER: linter, archivo de configuración y comando, ej. «ESLint, `eslint.config.js`, `npm run lint`»; 1 línea.}}

- ✅ Una excepción en una sola línea, con el motivo al lado.
- ❌ Desactivar una regla para todo el archivo sin decir por qué.

### STK-03 · DEBE
**Escribe los tests con el framework del stack, en la ubicación acordada.**
Por qué: si cada quien prueba a su manera, CI no puede correrlo todo.

{{FILL STACK_TESTS: framework de tests, dónde viven los archivos y comando, ej. «Vitest, `*.test.ts` junto al código, `npm test`»; 1 a 2 líneas.}}

- ✅ El test de `invoice.ts` está en `invoice.test.ts` y corre en CI.
- ❌ Un script de prueba manual en la carpeta personal de alguien.

### STK-04 · DEBE
**Gestiona dependencias con el gestor del stack y commitea el lockfile.**
Por qué: sin lockfile, dos builds del mismo commit pueden instalar versiones distintas.

{{FILL STACK_DEPENDENCIES: gestor de paquetes y nombre del lockfile, ej. «pnpm, `pnpm-lock.yaml`»; 1 línea.}}

- ✅ El PR que agrega una dependencia incluye el cambio del lockfile.
- ❌ El lockfile en `.gitignore`.

### STK-05 · DEBE
**Representa y propaga los errores con el mecanismo del stack. Concreta ERR-01 y ERR-02.**
Por qué: mezclar mecanismos (excepciones, valores de retorno, códigos) hace que se pierdan errores.

{{FILL STACK_ERRORS: mecanismo de errores del stack y cómo agregar contexto, con un ejemplo ✅ y uno ❌ de máximo 3 líneas cada uno.}}

### STK-06 · DEBE
**Usa la librería de logging acordada, con el id de correlación incluido. Concreta LOG-01 y LOG-04.**
Por qué: una sola librería permite un formato y una configuración únicos.

{{FILL STACK_LOGGING: librería de logging y cómo obtener un logger con el id de correlación, con un ejemplo de máximo 2 líneas.}}

## Reglas propias del stack

{{FILL STACK_RULES: hasta 5 reglas más en el mismo formato (STK-07 en adelante), solo si el stack lo necesita; si no hay, borra esta sección.}}
