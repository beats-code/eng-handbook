# Calidad

> **Propósito:** qué entendemos por código de calidad y cuánto esfuerzo poner en ella.
> **Aplica a:** todo el equipo de ingeniería y los agentes de IA.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `QUA`

### QUA-01 · DEBE
**Prueba en proporción al riesgo: más donde un error cuesta dinero, datos o confianza.**
Por qué: los tests tienen costo; donde más se pagan es en lo que duele romper.
- ✅ El cálculo de impuestos tiene tests por cada caso límite; un texto de la interfaz no tiene ninguno.
- ❌ 100 % de cobertura en getters y ningún test del cobro.

### QUA-02 · DEBE
**Trata la seguridad y la privacidad como parte del cambio, no como un paso posterior.**
Por qué: lo que se deja «para después» llega a producción.
- ✅ El endpoint nuevo exige autenticación y valida permisos desde su primer PR.
- ❌ «Primero que funcione, la autorización la agregamos en otro ticket.»

### QUA-03 · DEBE
**No pongas secretos en el código, los logs ni los prompts.**
Por qué: un secreto que tocó el repositorio o una herramienta externa hay que darlo por filtrado.
- ✅ `apiKey = readSecret("PAYMENTS_API_KEY")`
- ❌ `apiKey = "a8f3c1d9e07b42..."`

### QUA-04 · DEBERÍA
**Haz observable lo que construyes: si falla, debes enterarte antes que el usuario.**
Por qué: no puedes operar lo que no puedes ver.
- ✅ El job nocturno registra cuántos registros procesó y alerta si fueron cero.
- ❌ Un proceso que falla en silencio hasta que soporte recibe una queja.

### QUA-05 · DEBERÍA
**Arregla la causa, no solo el síntoma.**
Por qué: un síntoma tapado vuelve, y la próxima vez con menos pistas.
- ✅ «El timeout venía de una consulta sin índice. Agregué el índice y un test de rendimiento.»
- ❌ Subir el timeout de 5 s a 60 s y cerrar el ticket.

### QUA-06 · DEBE
**Si un secreto se filtra, rótalo de inmediato. Borrarlo del historial no basta.**
Por qué: desde que se publicó hay que asumir que alguien lo copió, y una copia no se borra.
- ✅ El token aparece en un commit: lo revocas, generas uno nuevo y después limpias el historial.
- ❌ Hacer force push sin ese commit y seguir usando el mismo token.
