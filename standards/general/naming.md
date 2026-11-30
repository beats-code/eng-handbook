# Naming

> **Propósito:** cómo nombrar variables, funciones, tipos y archivos para que el código se entienda sin comentarios.
> **Aplica a:** código de cualquier stack, escrito por personas o por agentes de IA. Los estándares de cada stack la concretan.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `NAM`

### NAM-01 · DEBE
**Escribe los identificadores en {{CODE_LANGUAGE}}.**
Por qué: mezclar idiomas obliga a adivinar cómo se llama cada cosa.
- ✅ Todo el código usa el mismo idioma; los textos para el usuario van aparte.
- ❌ `getFacturasVencidas()` junto a `calcularTax()`.

### NAM-02 · DEBE
**Nombra por lo que algo es o hace, no por cómo está implementado.**
Por qué: la implementación cambia; el propósito, casi nunca.
- ✅ `overdueInvoices`
- ❌ `invoiceList2`, `tempArray`

### NAM-03 · DEBE
**Usa un solo nombre por concepto en todo el código, el mismo que usa el negocio.**
Por qué: si una misma cosa tiene tres nombres, alguien creerá que son tres cosas.
- ✅ Siempre `customer`, en la base de datos, la API y la interfaz.
- ❌ `customer`, `client` y `account` para la misma entidad.

### NAM-04 · DEBE
**Nombra los booleanos como una pregunta de sí o no.**
Por qué: `if isActive` se lee solo; `if status` obliga a buscar qué contiene.
- ✅ `isActive`, `hasPermission`, `canRetry`
- ❌ `active`, `flag`, `status`

### NAM-05 · DEBE
**Pon la unidad en el nombre cuando el tipo no la dice.**
Por qué: confundir segundos con milisegundos o pesos con centavos es un bug clásico.
- ✅ `timeoutMs`, `priceCents`, `maxSizeBytes`
- ❌ `timeout`, `price`

### NAM-06 · DEBERÍA
**Nombra las funciones con un verbo que describa su efecto.**
Por qué: el nombre debe avisar si la función solo lee o también cambia algo.
- ✅ `sendInvoice()`, `calculateTotal()`, `findCustomerById()`
- ❌ `process()`, `handle()`, `doStuff()`

### NAM-07 · DEBERÍA
**Evita abreviaturas, salvo las universales como `id`, `url` o `http`.**
Por qué: una abreviatura obvia para quien la escribió es un acertijo para quien la lee.
- ✅ `userCount`, `requestId`
- ❌ `usrCnt`, `rqId`
