# Seguridad

> **Propósito:** dónde están las reglas de seguridad del handbook, agrupadas por tema.
> **Aplica a:** quien revisa o escribe código con impacto en seguridad, sea persona o agente de IA.
> **Tipo:** agnóstico. Índice: no tiene reglas propias.

Las reglas de seguridad viven en el documento donde se aplican, para que se cumplan sin cargar un archivo aparte. Este índice las reúne; `check-rules.sh` falla si cita una regla que no existe.

| Tema | Reglas |
|---|---|
| Secretos | QUA-03, QUA-06, LOG-02, TPL-05 |
| Seguridad desde el primer PR | QUA-02, AIG-04 |
| Entrada externa y errores | ERR-04, ERR-05 |
| Autorización | AIR-05 |
| Datos personales y de prueba | LOG-02, AIG-03, TST-04 |
| Dependencias | SIM-03, AIR-02 |
| Herramientas y agentes de IA | AIG-01, AGT-02, AGT-03, AGT-04 |
| Revisión y protección de rama | PR-06, PR-07, CR-04, REL-07 |
| Brechas | INC-01, INC-03, INC-05 |

Una regla de seguridad nueva va en el documento de su tema, con su prefijo, y se suma a esta tabla.
