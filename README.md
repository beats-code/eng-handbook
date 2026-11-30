# Engineering Handbook de {{NOMBRE_EMPRESA}}

> **Propósito:** cómo trabajamos en ingeniería: proceso, estándares y límites para código asistido por IA.
> **Aplica a:** todo el equipo de ingeniería de {{NOMBRE_EMPRESA}} y a los agentes de IA que revisan o generan código.
> **Tipo:** agnóstico.

## Qué hay aquí

| Carpeta | Qué contiene | Tipo |
|---|---|---|
| `principles/` | Valores de ingeniería: cómo decidimos cuando no hay regla. | Agnóstico |
| `process/` | Pull requests, code review, releases, incidentes. | Agnóstico |
| `standards/general/` | Naming, errores, logging. | Agnóstico |
| `standards/_stack-template/` | Plantilla para escribir los estándares de un stack. | Plantilla |
| `ai/` | Reglas para código asistido por IA y para agentes. | Agnóstico |
| `adr/` | Cómo registrar decisiones de arquitectura. | Agnóstico |
| `templates/` | Estructura y convenciones para scaffolds por stack. | Plantilla |

Lo específico de {{NOMBRE_EMPRESA}} (arquitectura, dominio, decisiones) no vive en estas carpetas: va en ADRs y en los estándares de cada stack.

## Cómo leer una regla

Cada regla tiene esta forma, y así se cita:

```
PR-03 · DEBE
Enlaza el ticket en la descripción del PR.
Por qué: sin ticket nadie sabe qué problema resuelve el cambio.
✅ "Cierra {{HERRAMIENTA_TICKETS}}-123"   ❌ "arreglos varios"
```

- **DEBE**: obligatorio. Saltarla bloquea el merge, salvo excepción escrita en el PR.
- **DEBERÍA**: lo esperado. Si no la sigues, explica por qué en el PR.
- **PUEDE**: opcional. Úsala si ayuda.

El ID es estable: nunca se reutiliza ni se renumera. Si una regla se elimina, su ID queda marcado como `RETIRADA` en el mismo documento.

## Cómo adoptarlo (1-2 días)

1. Clona el repo y abre `PLACEHOLDERS.md`.
2. Resuelve los `{{VALOR}}` con buscar/reemplazar. Son datos: nombres, canales, números.
3. Escribe los `{{COMPLETAR: …}}`. Cada uno dice qué escribir y cuánto.
4. Por cada stack que uses, copia `standards/_stack-template/` a `standards/<stack>/` y llénala.
5. Registra la adopción como tu primer ADR en `adr/`.
6. Comprueba que no queda ninguno con el comando de `PLACEHOLDERS.md`.

## Cómo cambiarlo

- Cambiar una regla es un PR a este repo, revisado por {{RESPONSABLE_HANDBOOK}}.
- Subir o bajar el nivel de una regla (DEBE ↔ DEBERÍA) pide un ADR.
- Cada documento cabe en una página (~400 palabras). Si crece, se divide.

## Para agentes de IA

- Carga este README y el documento que aplica a la tarea. Cada regla se entiende sola.
- Cita reglas por ID en tus comentarios: `[PR-03] Falta el ticket en la descripción.`
- Si ninguna regla cubre el caso, dilo. No inventes reglas ni IDs.
- Ante una contradicción entre documentos, gana la regla de mayor nivel; si empatan, pregunta a un humano.

¿Dudas? Pregunta en {{CANAL_INGENIERIA}}.
