# Engineering Handbook de {{COMPANY_NAME}}

> **Propósito:** cómo trabajamos en ingeniería: proceso, estándares y límites para código asistido por IA.
> **Aplica a:** todo el equipo de ingeniería de {{COMPANY_NAME}} y a los agentes de IA que revisan o generan código.
> **Tipo:** agnóstico.

## Qué hay aquí

| Ruta | Qué contiene |
|---|---|
| `principles/` | Valores de ingeniería: cómo decidimos cuando no hay regla. |
| `process/` | Pull requests, code review, releases e incidentes, sobre GitHub. |
| `standards/general/` | Naming, errores, logging. |
| `standards/_stack-template/` | Plantilla para los estándares de un stack. |
| `ai/` | Reglas para código asistido por IA y para agentes. |
| `adr/` | Cómo registrar decisiones de arquitectura. |
| `templates/` | Estructura y convenciones para scaffolds por stack. |
| `AGENTS.md` | Qué carga un agente de IA y cómo cita las reglas. |
| `PLACEHOLDERS.md` | Todo lo que tu empresa debe llenar. |
| `SYNC.md` | Cómo traer mejoras de la plantilla sin perder lo tuyo. |
| `scripts/`, `.github/` | Resolver placeholders y verificar placeholders y reglas, en local y en CI. |

Las reglas propias de {{COMPANY_NAME}} viven en archivos propios (`*.local.md`, `adr/`, `standards/<stack>/`). En los archivos de la plantilla solo se tocan los placeholders. Así puedes sincronizar cuando quieras.

## Cómo leer una regla

Cada regla tiene esta forma, y así se cita:

```
PR-03 · DEBE
Enlaza el ticket en la descripción del PR.
Por qué: sin ticket nadie sabe qué problema resuelve el cambio.
✅ "Cierra {{TICKET_TRACKER}}-123"   ❌ "arreglos varios"
```

- **DEBE**: obligatorio. Saltarla bloquea el merge, salvo excepción escrita en el PR.
- **DEBERÍA**: lo esperado. Si no la sigues, explica por qué en el PR.
- **PUEDE**: opcional. Úsala si ayuda.

Cada documento con reglas declara su prefijo de IDs en el encabezado (`OWN`, `PR`…). El ID es estable: nunca se reutiliza ni se renumera. Si una regla se elimina, su ID queda marcado como `RETIRADA`. Las reglas propias llevan `L` en el ID (`PR-L01`) y viven en el `.local.md` del documento.

## Cómo adoptarlo (1-2 días)

1. Crea tu copia como dice `SYNC.md` («Primera vez»).
2. Copia `values.example.env` a `values.local.env`, llénalo y corre `sh scripts/apply-values.sh`.
3. Escribe cada `{{FILL NAME: …}}` que lista `PLACEHOLDERS.md`. La instrucción dice qué y cuánto.
4. Por cada stack, copia `standards/_stack-template/` a `standards/<stack>/` y `templates/_stack-template/` a `templates/<stack>/`, y llénalas.
5. Registra la adopción como tu primer ADR en `adr/`.
6. Corre `sh scripts/check-placeholders.sh`: debe decir OK. CI lo corre en cada PR.

## Cómo cambiarlo

- Una regla nueva o distinta para {{COMPANY_NAME}} va en el `.local.md` del documento. Si reemplaza una de la plantilla, dilo: «Reemplaza PR-03».
- Reemplazar o bajar de nivel un DEBE pide un ADR.
- Todo cambio es un PR revisado por {{HANDBOOK_OWNER}}.
- Si la mejora sirve a cualquier empresa, propónla en la plantilla (ver `SYNC.md`).
- Cada documento cabe en una página (~400 palabras). Si crece, se divide.

¿Dudas? Pregunta en {{ENGINEERING_CHANNEL}}.
