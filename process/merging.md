# Merge

> **Propósito:** quién aprueba un PR y cuándo se puede mergear.
> **Aplica a:** quien aprueba o mergea un PR en GitHub, y a quien configura la protección de ramas.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `PR`

Continúa `process/pull-requests.md`: comparte el prefijo `PR` y sus IDs no cambiaron.

### PR-06 · DEBE
**Mergea a una rama protegida (`{{MAIN_BRANCH}}` y las del camino de release, REL-01) solo con {{PR_MIN_APPROVALS}} aprobación(es) humanas, o con el review del dueño si aplica PR-07, y todos los checks en verde.**
Por qué: la protección de rama solo sirve si nadie la esquiva.
- ✅ Esperas la aprobación del CODEOWNER del módulo que tocaste.
- ❌ Usas permisos de admin para saltarte la protección «porque es urgente».

### PR-07 · DEBE
**Si no hay un segundo revisor humano, el dueño del repo revisa el PR como si fuera ajeno y lo mergea dejando un review escrito.**
Por qué: un agente que abre PRs con la cuenta de una persona, o un equipo de una sola persona, no consigue una segunda aprobación; sin esta regla, PR-06 se salta en silencio.

El review escrito dice qué revisaste (diff completo, tests, áreas sensibles) y queda en el PR antes del merge. Un agente nunca cuenta como ese revisor (AGT-01).

- ✅ El agente abrió el PR con la cuenta de Ana. Ana revisa el diff completo, comenta «Revisado: diff completo; los tests nuevos fallan sin el cambio; no toca áreas sensibles» y mergea.
- ❌ Mergear el PR del agente sin abrir el diff porque «los checks pasaron».
