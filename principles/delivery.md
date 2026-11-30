# Entrega

> **Propósito:** cómo llevar cambios a producción de forma frecuente y segura.
> **Aplica a:** todo el equipo de ingeniería y los agentes de IA.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `DEL`

### DEL-01 · DEBERÍA
**Entrega en cambios pequeños, que alguien pueda revisar de una sentada.**
Por qué: un PR grande se revisa peor, se mergea más tarde y falla de formas más difíciles de aislar.
- ✅ Tres PRs: modelo de datos, lógica, interfaz. Cada uno se puede desplegar solo.
- ❌ Un PR de 2.000 líneas con «toda la feature».

### DEL-02 · DEBE
**Haz que todo cambio en producción se pueda revertir o apagar.**
Por qué: lo que no puedes deshacer en minutos se convierte en un incidente largo.
- ✅ La funcionalidad nueva sale detrás de un feature flag; una columna se deja de usar en un release y se borra en otro.
- ❌ Un mismo release cambia el formato de los datos guardados y el código que los lee.

### DEL-03 · DEBERÍA
**Muestra el trabajo temprano.**
Por qué: un enfoque equivocado detectado el primer día cuesta una conversación; detectado al final, cuesta la tarea entera.
- ✅ Abres un PR en borrador con el enfoque y pides opinión antes de completarlo.
- ❌ Trabajas dos semanas en una rama y lo presentas terminado.

### DEL-04 · DEBERÍA
**Define «terminado» antes de empezar, incluyendo cómo lo vas a comprobar.**
Por qué: sin criterio de cierre, la tarea no termina o termina en algo que nadie pidió.
- ✅ «Hecho cuando el reporte carga en menos de 2 s con 10.000 filas, medido en staging.»
- ❌ «Mejorar el rendimiento del reporte.»

### DEL-05 · DEBERÍA
**Automatiza lo que se repite y puede fallar por olvido.**
Por qué: una checklist depende de la memoria de alguien; un check automático, no.
- ✅ CI bloquea el merge si faltan tests o el linter falla.
- ❌ Una wiki con «recuerda correr los tests antes de mergear».
