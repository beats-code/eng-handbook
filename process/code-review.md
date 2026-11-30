# Code review

> **Propósito:** cómo revisar un PR para que sea útil y no un cuello de botella.
> **Aplica a:** quien revisa un PR en GitHub, sea persona o agente de IA, y quien lo recibe.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `CR`

### CR-01 · DEBE
**Da la primera respuesta a un PR dentro de {{FIRST_REVIEW_SLA}}.**
Por qué: un PR esperando bloquea a su autor y envejece contra la rama principal.
- ✅ «Hoy no alcanzo a revisarlo entero; lo hago mañana a primera hora.»
- ❌ Silencio durante tres días.

### CR-02 · DEBE
**Revisa comportamiento, diseño y riesgo. El estilo es trabajo del linter.**
Por qué: el tiempo de quien revisa vale más en lo que una herramienta no ve.
- ✅ «¿Qué pasa si `order.items` llega vacío? Aquí dividirías por cero.»
- ❌ Veinte comentarios sobre espacios y comillas.

### CR-03 · DEBE
**Empieza cada comentario con su intención: `bloqueante:`, `sugerencia:`, `pregunta:` o `nit:`.**
Por qué: el autor necesita saber qué es obligatorio y qué es opinión.
- ✅ «bloqueante: este endpoint no valida permisos.» / «nit: `data2` no dice qué contiene.»
- ❌ «Yo esto lo haría distinto.»

### CR-04 · DEBE
**Aprueba solo lo que entendiste. Si no lo entiendes, pregunta.**
Por qué: una aprobación es tu firma; vale lo que entendiste.
- ✅ «pregunta: ¿por qué el reintento es infinito? No veo el límite.»
- ❌ Aprobar un diff de 800 líneas a los dos minutos.

### CR-05 · DEBERÍA
**Comenta el código, no a la persona, y propón una alternativa cuando señales un problema.**
Por qué: un comentario que se siente como ataque se discute; uno con alternativa se arregla.
- ✅ «sugerencia: un diccionario aquí evita la búsqueda lineal. Algo así: …»
- ❌ «¿Por qué hiciste esto así?»

### CR-06 · DEBE
**El autor responde cada comentario; quien revisa, no el autor, marca el hilo como resuelto.**
Por qué: un hilo cerrado por el autor puede esconder un problema que nadie verificó.
- ✅ El autor responde «Arreglado en a1b2c3d» y quien revisa lo comprueba y resuelve.
- ❌ El autor resuelve todos los hilos sin responder y vuelve a pedir review.
