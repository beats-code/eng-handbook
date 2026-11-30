# Incidentes

> **Propósito:** cómo actuar cuando producción falla, desde la primera alerta hasta el postmortem.
> **Aplica a:** todo el equipo de ingeniería y los agentes de IA que apoyan durante un incidente.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `INC`

| Severidad | Cuándo |
|---|---|
| SEV1 | Servicio caído para todos, pérdida de datos o brecha de seguridad. |
| SEV2 | Una funcionalidad importante falla o se degrada para muchos usuarios. |
| SEV3 | Fallo menor, con alternativa o pocos afectados. |

### INC-01 · DEBE
**Declara el incidente en {{INCIDENT_CHANNEL}} en cuanto lo sospeches.**
Por qué: una falsa alarma cuesta un mensaje; un incidente tardío cuesta clientes.
- ✅ «Posible SEV2: los pagos fallan desde las 10:40. Investigo.»
- ❌ Investigar solo una hora antes de avisar.

### INC-02 · DEBE
**Nombra a una persona que coordina. Esa persona no depura.**
Por qué: si todos depuran, nadie decide, comunica ni lleva la línea de tiempo.
- ✅ «Coordino yo. Ana revisa la base de datos, Luis el último release.»
- ❌ Cinco personas probando cosas distintas sin decírselo.

Cómo llamar a la persona de guardia:

{{FILL INCIDENT_PAGING: herramienta y forma exacta de llamar a la guardia, y a quién escalar si no responde; 2 a 3 líneas.}}

### INC-03 · DEBE
**Mitiga primero; la causa raíz se busca después.**
Por qué: los usuarios necesitan que funcione, no saber por qué falló.
- ✅ Revertir el último release y después investigar.
- ❌ Depurar en producción mientras los pagos siguen fallando.

### INC-04 · DEBE
**Ningún agente de IA ejecuta acciones en producción durante un incidente sin la aprobación explícita de una persona.**
Por qué: bajo presión, una acción automática equivocada multiplica el daño.
- ✅ El agente propone «revertir a v2.3.9» y la persona que coordina lo aprueba.
- ❌ El agente reinicia servicios por su cuenta.

### INC-05 · DEBE
**Escribe un postmortem sin culpables para cada SEV1 y SEV2 dentro de {{POSTMORTEM_DEADLINE}}.**
Por qué: si buscas culpables, la gente esconde información y el fallo se repite.
- ✅ «El deploy no tenía check de migraciones», con acciones abiertas como issues con responsable.
- ❌ «Fallo humano de Juan.»
