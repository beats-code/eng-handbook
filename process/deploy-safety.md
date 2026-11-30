# Desplegar sin romper

> **Propósito:** cómo desplegar de forma que un fallo se detecte y se revierta rápido.
> **Aplica a:** quien despliega a producción, sea persona o agente de IA.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `REL`

Continúa `process/releases.md`: comparte el prefijo `REL` y sus IDs no cambiaron.

### REL-03 · DEBE
**Antes de desplegar, sabe cómo vas a revertir.**
Por qué: buscar cómo revertir en medio de un incidente lo alarga.

Cómo se revierte un release:

{{FILL ROLLBACK_PROCEDURE: pasos para revertir un release en tu plataforma de despliegue, con el comando o botón exacto; máximo 5 pasos numerados.}}

- ✅ Revisas el procedimiento antes de un cambio de riesgo.
- ❌ Descubres en pleno incidente que el release anterior ya no existe.

### REL-04 · DEBE
**Haz las migraciones de datos compatibles con la versión anterior del código.**
Por qué: durante un despliegue o una reversión, conviven el código viejo y el nuevo.
- ✅ Agregar la columna nueva, escribir en ambas, migrar los datos, y en otro release borrar la vieja.
- ❌ Renombrar una columna en el mismo release que cambia el código que la usa.

### REL-05 · DEBE
**Vigila el sistema durante {{POST_DEPLOY_WATCH_MINUTES}} minutos después de desplegar.**
Por qué: la mayoría de los fallos de un release aparecen en los primeros minutos.
- ✅ Miras errores y latencia del servicio, y reviertes si empeoran.
- ❌ Despliegas y te vas a una reunión.
