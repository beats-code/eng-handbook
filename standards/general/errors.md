# Manejo de errores

> **Propósito:** cómo detectar, propagar y reportar errores sin perder información ni exponerla.
> **Aplica a:** código de cualquier stack, escrito por personas o por agentes de IA. Los estándares de cada stack la concretan.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `ERR`

### ERR-01 · DEBE
**No te tragues un error: manéjalo, propágalo o falla.**
Por qué: un error silenciado aparece después, lejos de su causa.
- ✅ `catch err: log.error(...); throw err`
- ❌ `try: chargeInvoice() catch: pass`

### ERR-02 · DEBE
**Agrega contexto al propagar: qué intentabas hacer y sobre qué.**
Por qué: «connection refused» solo no dice qué estaba fallando ni para quién.
- ✅ `throw Error("charging invoice {invoiceId}", cause = err)`
- ❌ `throw err` tras cinco capas, sin saber de dónde vino.

### ERR-03 · DEBE
**Separa los errores esperados de los inesperados.**
Por qué: unos se explican al usuario; los otros son bugs y alguien debe enterarse.
- ✅ Email inválido: respuesta 400 con el campo que falló. Base de datos caída: log de error, alerta y respuesta 500 genérica.
- ❌ Todo responde 500 con «Error inesperado».

### ERR-04 · DEBE
**No muestres detalles internos al usuario.**
Por qué: stack traces, consultas y rutas le dan pistas a un atacante.
- ✅ `{ "error": "invoice_not_found", "requestId": "abc123" }`
- ❌ `{ "error": "SELECT * FROM invoices WHERE id=..." }`

### ERR-05 · DEBE
**Valida toda entrada externa en el borde del sistema y falla rápido.**
Por qué: un dato inválido que entra viaja hasta romper algo lejos de donde llegó.
- ✅ El endpoint valida el payload antes de llamar a la lógica de negocio.
- ❌ La función de cálculo descubre que `quantity` es negativo.

### ERR-06 · DEBERÍA
**Reintenta solo operaciones idempotentes, con un límite y espera creciente.**
Por qué: reintentar un cobro puede cobrar dos veces, y reintentar sin límite derriba al servicio que ya estaba mal.
- ✅ `retry(fetchRate, maxAttempts = 3, backoff = exponential)`
- ❌ `while not ok: chargeCard()`
