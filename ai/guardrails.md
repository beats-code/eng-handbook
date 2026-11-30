# Guardrails para código asistido por IA

> **Propósito:** qué herramientas de IA se usan, con qué datos y cómo se declara su uso.
> **Aplica a:** toda persona que use IA para escribir, revisar o explicar código, y los agentes que lo generan.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `AIG`

### AIG-01 · DEBE
**Usa solo herramientas de IA aprobadas, y cada una solo para lo que fue aprobada.**
Por qué: cada herramienta tiene sus propias condiciones sobre qué hace con lo que le envías.

Herramientas aprobadas:

{{FILL APPROVED_AI_TOOLS: herramientas de IA permitidas, para qué se usa cada una y con qué cuenta; una línea por herramienta.}}

- ✅ Usas el asistente aprobado con la cuenta de la empresa.
- ❌ Pegas código del repo en un chatbot con tu cuenta personal.

### AIG-02 · DEBE
**Declara en el PR si usaste IA, con qué herramienta y en qué partes.**
Por qué: quien revisa sabe dónde mirar con más cuidado.
- ✅ Sección «Asistencia de IA: Claude Code generó `parser.ts` y sus tests; el resto es manual.»
- ❌ Un PR generado casi entero por un agente, sin decirlo.

### AIG-03 · DEBE
**Nunca envíes a una herramienta de IA datos que no está aprobada para recibir.**
Por qué: lo que entra a una herramienta externa puede quedar almacenado o usarse para entrenar.

Datos que nunca salen hacia una herramienta de IA:

{{FILL DATA_CLASSIFICATION: datos que no se envían a ninguna herramienta de IA (ej. datos personales de clientes, credenciales) y cuáles solo a algunas; máximo 6 líneas.}}

- ✅ Reproduces el bug con datos sintéticos.
- ❌ Pegas un volcado de la base de producción para que la IA «encuentre el error».

### AIG-04 · DEBE
**Pide revisión humana de alguien con dominio en las áreas sensibles, aunque la IA solo haya sugerido el cambio.**
Por qué: ahí un error sutil cuesta dinero, datos o seguridad.

Áreas sensibles:

{{FILL SENSITIVE_AREAS: rutas o módulos que siempre requieren revisión humana experta (ej. autenticación, pagos, migraciones, infraestructura); idealmente los mismos de CODEOWNERS.}}

- ✅ El cambio en `auth/` espera la aprobación del CODEOWNER de seguridad.
- ❌ «Lo generó la IA y los tests pasan», en un cambio de permisos.

### AIG-05 · PUEDE
**Genera con IA, sin restricción extra, lo que es fácil de verificar.**
Por qué: ahí la IA ahorra tiempo y un error se detecta al primer vistazo o en los tests.
- ✅ Tests, boilerplate, documentación, refactors mecánicos, scripts de una sola vez.
- ❌ Usar esta regla para un cambio que toca un área sensible (AIG-04).
