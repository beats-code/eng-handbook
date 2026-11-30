# Responsabilidad

> **Propósito:** quién responde por el código y qué significa responder.
> **Aplica a:** todo el equipo de ingeniería y los agentes de IA.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `OWN`

### OWN-01 · DEBE
**Responde por lo que mergeas, aunque lo haya escrito otra persona o una IA.**
Por qué: si el código no tiene dueño, sus bugs tampoco.
- ✅ «El agente generó el parser. Lo revisé línea por línea y respondo yo si falla.»
- ❌ «Eso lo escribió la IA, no sé bien qué hace.»

### OWN-02 · DEBE
**Comprueba que tu cambio funciona en producción, no solo que se desplegó.**
Por qué: «desplegado» y «funcionando» no son lo mismo.
- ✅ Después del release miras las métricas y los logs del flujo que tocaste.
- ❌ Mergeas un viernes a última hora y te desconectas.

### OWN-03 · DEBERÍA
**Si ves algo roto, avisa o arréglalo. No asumas que otro ya lo hizo.**
Por qué: lo que todos ven y nadie reporta se queda roto.
- ✅ Abres un issue con los pasos para reproducirlo, o lo dices en el canal del equipo.
- ❌ «Ese test siempre falla, lo reintento hasta que pase.»

### OWN-04 · DEBERÍA
**Deja el código que tocas un poco mejor, sin desviar el propósito del PR.**
Por qué: las mejoras pequeñas y constantes evitan reescrituras grandes.
- ✅ Renombras una variable confusa dentro de la función que estás cambiando.
- ❌ Reformateas 40 archivos en el PR de un bugfix.

### OWN-05 · DEBERÍA
**Di «no sé» o «me equivoqué» en cuanto lo sepas.**
Por qué: un error admitido a tiempo cuesta horas; escondido, cuesta incidentes.
- ✅ «Mi PR de ayer rompió la exportación. Ya lo estoy revirtiendo.»
- ❌ Lo arreglas en silencio con otro PR sin avisar a quien se vio afectado.
