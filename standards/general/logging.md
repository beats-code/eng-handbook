# Logging

> **Propósito:** qué registrar, cómo y qué nunca, para poder operar el sistema.
> **Aplica a:** código de cualquier stack, escrito por personas o por agentes de IA. Los estándares de cada stack la concretan.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `LOG`

### LOG-01 · DEBE
**Escribe logs estructurados: un mensaje fijo y los datos como campos.**
Por qué: los campos se pueden filtrar y agregar; el texto interpolado, no.
- ✅ `log.info("invoice charged", invoiceId = id, amountCents = amount)`
- ❌ `log.info("charged invoice " + id + " for " + amount)`

### LOG-02 · DEBE
**Nunca registres secretos ni datos personales sensibles.**
Por qué: los logs se copian, se exportan y los lee mucha gente; lo que entra ahí se considera filtrado.
- ✅ `log.info("login ok", userId = user.id)`
- ❌ `log.debug("login", email = email, password = password)`

### LOG-03 · DEBE
**Usa el nivel según quién tiene que reaccionar.**
Por qué: si todo es ERROR, nadie mira los errores.
- ✅ ERROR: alguien debe actuar. WARN: algo se degradó pero se recuperó. INFO: un evento de negocio. DEBUG: detalle para desarrollo, apagado en producción.
- ❌ `log.error("user not found")` cuando el usuario escribió mal su email.

### LOG-04 · DEBE
**Incluye el id de correlación en cada log de una petición o un job.**
Por qué: sin él no puedes seguir una petición a través de varios servicios.
- ✅ `log.info("payment sent", requestId = ctx.requestId, ...)`
- ❌ Logs sueltos que no se pueden unir con los de otro servicio.

### LOG-05 · DEBE
**Registra un error una sola vez, donde se maneja.**
Por qué: el mismo error repetido en cada capa parece cinco incidentes distintos.
- ✅ Las capas internas propagan con contexto; el manejador de la petición registra una vez.
- ❌ `catch err: log.error(err); throw err` en cada función.

### LOG-06 · DEBERÍA
**Registra eventos, no cada paso.**
Por qué: el volumen cuesta dinero y entierra lo importante.
- ✅ `log.info("batch processed", items = 10000, failed = 3)`
- ❌ Un log por cada uno de los 10.000 elementos.
