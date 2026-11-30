# Cómo revisar código generado por IA

> **Propósito:** qué mirar con más cuidado cuando revisas un PR hecho total o parcialmente con IA.
> **Aplica a:** quien revisa un PR que declara asistencia de IA, sea persona o agente.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `AIR`

Todo lo de `process/code-review.md` sigue aplicando. Esto se suma.

### AIR-01 · DEBE
**Comprueba que existe cada función, API, opción y versión que usa el código.**
Por qué: la IA inventa APIs con nombres plausibles.
- ✅ «pregunta: no encuentro `parseStrict` en la documentación de esta versión, ¿de dónde sale?»
- ❌ Aprobar porque «se ve bien escrito».

### AIR-02 · DEBE
**Verifica que cada dependencia nueva existe, es el paquete oficial y es necesaria.**
Por qué: hay paquetes maliciosos publicados con los nombres que la IA suele inventar.
- ✅ Confirmas el repositorio y el mantenedor del paquete antes de aprobar.
- ❌ Aceptar un paquete con pocas descargas y un nombre casi igual al conocido.

### AIR-03 · DEBE
**Revisa el diff completo, incluidos los archivos que no deberían haber cambiado.**
Por qué: para cumplir su objetivo, un agente puede «arreglar» cosas fuera del alcance.
- ✅ «bloqueante: este PR desactiva una regla del linter y marca un test como omitido.»
- ❌ Revisar solo el archivo principal y dar por buenos los demás.

### AIR-04 · DEBE
**Confirma que los tests fallarían sin el cambio y que prueban comportamiento, no la implementación.**
Por qué: la IA escribe tests que siempre pasan, porque comprueban lo mismo que el código hace.
- ✅ Revertir el cambio en local y ver que el test falla.
- ❌ Un test que mockea todo y verifica que se llamó al mock.

### AIR-05 · DEBE
**Busca la validación, la autorización y el manejo de errores que falten.**
Por qué: la IA resuelve el camino feliz y suele omitir los bordes.
- ✅ «bloqueante: el endpoint nuevo no verifica que el pedido sea del usuario.»
- ❌ Asumir que si funciona en la demo, es seguro.

### AIR-06 · DEBE
**Si el autor no puede explicar una parte del código, esa parte no se mergea.**
Por qué: quien mergea responde por el código (OWN-01), y nadie responde por lo que no entiende.
- ✅ «bloqueante: **[AIR-06 · DEBE]** nadie supo explicar por qué este reintento usa 7 segundos. Explícalo o simplifícalo antes de mergear.»
- ❌ Aprobar aunque el autor respondió «No sé, así lo generó».
