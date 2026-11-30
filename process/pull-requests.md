# Pull requests

> **Propósito:** cómo abrir un PR que se pueda revisar rápido y mergear sin sorpresas.
> **Aplica a:** quien abre un PR en GitHub, sea persona o agente de IA.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `PR`

### PR-01 · DEBE
**Haz que cada PR resuelva una sola cosa.**
Por qué: si mezclas cambios, no se pueden revisar ni revertir por separado.
- ✅ Un PR arregla el bug de redondeo; otro, aparte, actualiza dependencias.
- ❌ «Fix de redondeo + refactor del módulo de pagos + bump de versiones».

### PR-02 · DEBE
**Explica en la descripción qué cambia, por qué y cómo lo probaste.**
Por qué: quien revisa no debería tener que adivinar la intención leyendo el diff.
- ✅ «Qué: el total redondea a 2 decimales. Por qué: diferencias de 1 centavo en facturas. Cómo lo probé: test nuevo con los 3 casos reportados.»
- ❌ Descripción vacía, o «ver commits».

### PR-03 · DEBE
**Enlaza el ticket en la descripción del PR.**
Por qué: sin ticket nadie sabe qué problema resuelve el cambio.
- ✅ «Cierra {{TICKET_TRACKER}}-123»
- ❌ «arreglos varios»

### PR-04 · DEBE
**Abre el PR como borrador hasta que CI esté en verde y la descripción esté completa.**
Por qué: pedir review de algo que no compila hace perder el tiempo de otra persona.
- ✅ Draft mientras trabajas; «Ready for review» cuando todos los checks pasan.
- ❌ Pides review con CI en rojo y «ahora lo arreglo».

### PR-05 · DEBERÍA
**Mantén el PR por debajo de {{PR_MAX_LINES}} líneas cambiadas, sin contar archivos generados.**
Por qué: pasado ese tamaño, la revisión se vuelve superficial.
- ✅ Una feature grande en PRs encadenados, cada uno desplegable.
- ❌ Un PR enorme con «es que todo está relacionado».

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
