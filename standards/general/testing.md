# Testing

> **Propósito:** cómo escribir tests que detecten fallos de verdad y en los que se pueda confiar.
> **Aplica a:** código de cualquier stack, escrito por personas o por agentes de IA. Los estándares de cada stack la concretan.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `TST`

### TST-01 · DEBE
**Acompaña cada bugfix con un test que falla sin el arreglo.**
Por qué: sin ese test, el mismo bug vuelve en el próximo refactor.
- ✅ Primero el test que reproduce el redondeo incorrecto, en rojo; después el arreglo, en verde.
- ❌ «Arreglado, lo probé a mano.»

### TST-02 · DEBE
**Haz los tests deterministas: sin red real, sin reloj real y sin depender del orden de ejecución.**
Por qué: un test que depende de su entorno falla por razones que no tienen que ver con el código.
- ✅ `clock = fixedClock("2026-01-15T10:00:00Z")` y la API externa reemplazada por un doble.
- ❌ Un test que llama a la API real del proveedor y falla cuando está caída.

### TST-03 · DEBE
**Arregla o quita un test inestable. Nunca lo reintentes hasta que pase.**
Por qué: un test que a veces falla enseña a ignorar los fallos, también los reales.
- ✅ Lo marcas como omitido con un issue enlazado y un responsable, y se arregla esa semana.
- ❌ Configurar CI para reintentar tres veces los tests que fallan.

### TST-04 · DEBE
**Usa datos de prueba sintéticos, nunca copiados de producción.**
Por qué: datos reales en el repo son una filtración, aunque el repo sea privado.
- ✅ `customer = buildCustomer(email = "test@example.com")`
- ❌ Un fixture con 200 clientes exportados de la base de producción.

### TST-05 · DEBERÍA
**Prueba el comportamiento a través de la interfaz pública, no los detalles internos.**
Por qué: un test atado a la implementación se rompe con cada refactor aunque nada cambie para el usuario.
- ✅ `assert total(cart) == 1500` después de agregar dos productos.
- ❌ Verificar que se llamó a una función privada con ciertos argumentos.

### TST-06 · DEBERÍA
**Nombra cada test por el comportamiento que verifica.**
Por qué: cuando falla, el nombre debe decir qué se rompió sin abrir el archivo.
- ✅ `rejectsExpiredCoupon`, `chargesShippingBelowMinimumOrder`
- ❌ `test1`, `testCoupon`, `itWorks`

## Cobertura

Este handbook no fija una cobertura mínima: una meta de líneas empuja a probar lo fácil en vez de lo riesgoso (QUA-01). Si tu empresa quiere un número, escríbelo como regla propia en `testing.local.md`.
