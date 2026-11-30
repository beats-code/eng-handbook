# Architecture Decision Records (ADR)

> **Propósito:** cuándo y cómo registrar una decisión de arquitectura.
> **Aplica a:** quien propone, aprueba o consulta una decisión técnica, sea persona o agente de IA.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `ADR`

Cada ADR es un archivo `adr/NNNN-titulo-en-kebab-case.md`, con número correlativo de 4 dígitos y nombre en inglés: `0007-use-postgresql-as-main-database.md`. Se crea copiando `_template.md`. El primero, `0001`, registra la adopción de este handbook; `_example-adoption.md` es un ejemplo completo que puedes copiar como punto de partida.

Estados: **Propuesto**, **Aceptado**, **Rechazado**, **Reemplazado por ADR-NNNN** y **Obsoleto**.

### ADR-01 · DEBE
**Escribe un ADR cuando la decisión es cara de revertir.**
Por qué: dentro de un año nadie recordará por qué se decidió así.
- ✅ Elegir base de datos o proveedor, cambiar un contrato público o el modelo de datos, afectar a varios equipos, o reemplazar o bajar de nivel un DEBE de este handbook.
- ❌ Un ADR para el nombre de una variable o la versión menor de una librería.

### ADR-02 · DEBE
**Propón el ADR en un PR con estado Propuesto; se acepta al mergearlo con la aprobación de {{ADR_APPROVERS}}.**
Por qué: la discusión queda junto a la decisión, y se sabe quién la aprobó.
- ✅ PR «ADR-0007: usar PostgreSQL», discutido, aprobado y mergeado como Aceptado.
- ❌ Un ADR escrito después de implementar, solo para cumplir.

### ADR-03 · DEBE
**Incluye en el contexto las alternativas consideradas y por qué se descartaron.**
Por qué: sin alternativas, la próxima persona propondrá lo mismo que ya se descartó.
- ✅ «Evaluamos MongoDB y DynamoDB; los descartamos porque necesitamos transacciones entre tablas.»
- ❌ «Elegimos PostgreSQL porque es el mejor.»

### ADR-04 · DEBE
**Escribe también las consecuencias negativas.**
Por qué: quien herede la decisión necesita saber qué costo se aceptó.
- ✅ «Nos obliga a operar réplicas y a planificar migraciones de esquema.»
- ❌ Una lista de consecuencias solo con ventajas.

### ADR-05 · DEBE
**No edites un ADR aceptado. Si la decisión cambia, escribe uno nuevo y cambia el estado del anterior a «Reemplazado por ADR-NNNN».**
Por qué: saber por qué cambiamos de opinión vale tanto como la decisión.
- ✅ ADR-0012 reemplaza a ADR-0007, y en el 0007 solo cambia el estado.
- ❌ Reescribir el ADR-0007 para que diga lo contrario.

### ADR-06 · DEBERÍA
**Haz que el ADR quepa en una página; los detalles van enlazados.**
Por qué: un ADR que nadie lee no evita repetir la discusión.
- ✅ Una página, con enlaces al benchmark y al diseño.
- ❌ Diez páginas con todo el análisis copiado.
