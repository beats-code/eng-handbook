# Engineering Handbook de {{COMPANY_NAME}}

> **Propósito:** cómo trabajamos en ingeniería: proceso, estándares y límites para código asistido por IA.
> **Aplica a:** todo el equipo de ingeniería de {{COMPANY_NAME}} y a los agentes de IA que revisan o generan código.
> **Tipo:** agnóstico.

## Qué hay aquí

| Ruta | Qué contiene |
|---|---|
| `principles/` | Valores de ingeniería: cómo decidimos cuando no hay regla. |
| `process/` | Pull requests, merge, code review, releases, despliegue seguro e incidentes, sobre GitHub. |
| `standards/` | Naming, errores, logging, testing e índice de seguridad; plantilla para los estándares de cada stack. |
| `ai/` | Reglas para código asistido por IA y para agentes. |
| `adr/` | Cómo registrar decisiones de arquitectura. |
| `templates/` | Lo que trae todo repo de código nuevo; plantilla de scaffold por stack. |
| `AGENTS.md`, `CLAUDE.md` | Qué carga un agente de IA y cómo cita las reglas. `CLAUDE.md` solo importa `AGENTS.md` para Claude Code. |
| `PLACEHOLDERS.md`, `SYNC.md` | Qué debe llenar tu empresa y cómo traer mejoras de la plantilla. |
| `scripts/`, `.github/` | Resuelven y verifican placeholders y reglas, en local y en CI. |

Lo propio de {{COMPANY_NAME}} vive en archivos propios (`*.local.md`, `adr/`, `standards/<stack>/`). En los archivos de la plantilla solo se tocan los placeholders; así puedes sincronizar cuando quieras.

## Supuestos

Asume GitHub para PRs, reviews, CODEOWNERS, CI y releases. Con otra plataforma, reemplaza en `.local.md` las reglas que dependen de ella (PR-04, PR-06, CR-06, REL-02, AIG-04, TPL-02, TPL-04) y adapta la sección «Cómo citar en GitHub» de `AGENTS.md` y el CI de `.github/`.

## Lo que NO incluye esta plantilla

Arquitectura y dominio (`architecture/`, `domain/`): son la capa propia de cada empresa. Créalas en tu copia; la plantilla nunca las crea, así que no chocan al sincronizar. Tampoco trae código de ningún stack.

## Cómo leer una regla

```
### PR-03 · DEBE
**Enlaza el ticket en la descripción del PR.**
Por qué: sin ticket nadie sabe qué problema resuelve el cambio.
- ✅ «Cierra {{TICKET_TRACKER}}-123»
- ❌ «arreglos varios»
```

- **DEBE**: obligatorio. Saltarla bloquea el merge, salvo excepción escrita en el PR.
- **DEBERÍA**: lo esperado. Si no la sigues, explica por qué en el PR.
- **PUEDE**: opcional.

Cada documento declara el prefijo de sus IDs en el encabezado. Un ID nunca se reutiliza ni se renumera; una regla eliminada queda marcada como `DEPRECATED`. Las reglas propias llevan `L` (`PR-L01`) y van en el `.local.md` del documento.

## Cómo adoptarlo (1-2 días)

1. Crea tu copia como dice `SYNC.md`.
2. Copia `values.example.env` a `values.local.env`, llénalo y corre `sh scripts/apply-values.sh`.
3. Escribe cada `{{FILL NAME: …}}` que lista `PLACEHOLDERS.md`.
4. Por cada stack, copia `standards/_stack-template/` a `standards/<stack>/` y `templates/_stack-template/` a `templates/<stack>/`, y llénalas.
5. Registra la adopción como tu primer ADR en `adr/`.
6. Corre `sh scripts/check-placeholders.sh` y `sh scripts/check-rules.sh`: ambos deben decir OK.

## Cómo cambiarlo

- Una regla que reemplaza otra lo dice: «Reemplaza PR-03». Reemplazar o bajar de nivel un DEBE pide un ADR.
- Todo cambio es un PR revisado por {{HANDBOOK_OWNER}}.
- Si la mejora sirve a cualquier empresa, propónla en la plantilla (ver `SYNC.md`).
- Cada documento cabe en una página (~400 palabras); si crece, se divide.

¿Dudas? Pregunta en {{ENGINEERING_CHANNEL}}.

---

Plantilla original: [beats-code/eng-handbook](https://github.com/beats-code/eng-handbook). Documentación bajo [CC BY 4.0](LICENSE): puedes copiarla y adaptarla citando la fuente. Los scripts, bajo [MIT](scripts/LICENSE).
