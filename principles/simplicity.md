# Simplicidad

> **Propósito:** cómo evitar que el código crezca más rápido que el problema que resuelve.
> **Aplica a:** todo el equipo de ingeniería y los agentes de IA.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `SIM`

### SIM-01 · DEBERÍA
**Escribe la solución más simple que resuelve el problema de hoy.**
Por qué: el código especulativo se mantiene para siempre y casi nunca se usa.
- ✅ Una función que cubre los dos proveedores de pago que existen.
- ❌ Un sistema de plugins «por si algún día hay más proveedores».

### SIM-02 · DEBERÍA
**Abstrae cuando tengas tres casos reales, no antes.**
Por qué: con uno o dos casos adivinas la forma de la abstracción, y casi siempre te equivocas.
- ✅ Copias una validación en dos lugares; al aparecer el tercero, la extraes.
- ❌ `BaseValidatorFactory` con un solo validador concreto.

### SIM-03 · DEBE
**Justifica en el PR cada dependencia nueva.**
Por qué: cada dependencia es código ajeno que tú actualizas, auditas y depuras.
- ✅ «Agrego una librería de fechas: manejar zonas horarias a mano es fuente conocida de bugs.»
- ❌ Una librería completa para rellenar un string con ceros a la izquierda.

### SIM-04 · DEBERÍA
**Prefiere código obvio a código ingenioso.**
Por qué: el código se lee muchas más veces de las que se escribe, y casi siempre con prisa.
- ✅
  ```
  activos = []
  para cada usuario en usuarios:
      si usuario.activo y no usuario.bloqueado:
          activos.agregar(usuario)
  ```
- ❌ `activos = usuarios |> filtrar(no ∘ (bloqueado ∨ ¬activo))`

### SIM-05 · PUEDE
**Borra código muerto sin pedir permiso. Está en el historial de git.**
Por qué: el código que nadie usa igual se lee, se compila y confunde.
- ✅ Eliminas una función sin llamadas y lo mencionas en el PR.
- ❌ Dejas bloques comentados «por si acaso».
