# Decisiones

> **Propósito:** cómo decidimos, quién decide y cuánto esfuerzo merece cada decisión.
> **Aplica a:** todo el equipo de ingeniería y los agentes de IA.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `DEC`

### DEC-01 · DEBERÍA
**Dale a cada decisión un esfuerzo proporcional a lo que cuesta revertirla.**
Por qué: tratar todo igual hace lentas las decisiones fáciles y apresuradas las difíciles.
- ✅ El nombre de un endpoint interno se decide en el PR; elegir una base de datos pide un ADR.
- ❌ Tres reuniones para nombrar un módulo y cinco minutos para elegir un proveedor de pagos.

### DEC-02 · DEBE
**Registra en un ADR toda decisión cara de revertir.**
Por qué: dentro de un año nadie recordará por qué se hizo así, y la discusión empezará de cero.
- ✅ Cambiar de cola de mensajes: ADR con alternativas, decisión y consecuencias.
- ❌ «Lo hablamos en una llamada», sin rastro escrito.

### DEC-03 · DEBERÍA
**Discute con datos o argumentos verificables, no con jerarquía.**
Por qué: la mejor idea gana solo si se puede comparar con las demás.
- ✅ «Lo medí: con el índice, el p95 baja de 800 ms a 120 ms.»
- ❌ «Lo hacemos así porque lo dice el lead.»

### DEC-04 · DEBERÍA
**Cuando se decide, apóyalo aunque hayas opinado distinto. Si aparecen datos nuevos, reabre con ellos.**
Por qué: una decisión que se discute a medias en cada PR no es una decisión.
- ✅ «No era mi opción, pero la implemento. Si el benchmark sale mal, lo traigo.»
- ❌ Implementar a medias tu alternativa dentro del PR que aplicaba la decisión.

### DEC-05 · DEBE
**Si una suposición es cara de deshacer, pregunta antes de asumirla.**
Por qué: preguntar cuesta minutos; deshacer una suposición equivocada, días.
- ✅ Un agente pregunta en el PR qué hacer con los registros duplicados antes de escribir la migración.
- ❌ Asumir que «nadie usa» un campo y borrarlo.
