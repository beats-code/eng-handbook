# Releases

> **Propósito:** por dónde pasa un cambio hasta producción, cuándo se despliega y cómo se marca cada versión.
> **Aplica a:** quien despliega a producción, sea persona o agente de IA.
> **Tipo:** agnóstico.
> **Prefijo de IDs:** `REL`

Cómo desplegar sin romper (reversión, migraciones y vigilancia) está en `process/deploy-safety.md`.

### REL-01 · DEBE
**Despliega solo a través de CI y siguiendo el camino de release, nunca desde una máquina local.**
Por qué: lo que sale de un laptop no se puede reproducir ni auditar.

Camino de release:

{{FILL RELEASE_PATH: por qué ramas pasa un cambio hasta producción, a qué entorno despliega cada una, quién mergea a cada una y cuál es el camino de un hotfix; si no hay etapa de prueba, escribe «merge a la rama principal despliega a producción»; máximo 5 líneas.}}

- ✅ El merge a la rama de prueba despliega a staging; el PR de promoción a `{{MAIN_BRANCH}}` despliega a producción.
- ❌ «Lo subí directo desde mi máquina porque el pipeline tardaba.»

### REL-02 · DEBE
**Marca cada release con un tag y notas en GitHub Releases que listen los PRs incluidos.**
Por qué: ante un problema, lo primero que se pregunta es «¿qué cambió?».
- ✅ `v2.4.0` con las notas generadas por GitHub a partir de los PRs.
- ❌ Releases sin tag; para saber qué salió hay que leer el log de commits.

### REL-06 · DEBE
**Respeta las ventanas en que no se despliega.**
Por qué: desplegar sin nadie disponible para reaccionar convierte un fallo menor en uno largo.

Cuándo no se despliega:

{{FILL RELEASE_FREEZE: días, horarios o fechas en que no se despliega a producción y quién autoriza una excepción; 1 a 3 líneas.}}

- ✅ Esperas al lunes para un cambio de riesgo.
- ❌ Un cambio grande el viernes por la tarde.

### REL-07 · DEBE
**No te saltes etapas del camino de release. Un hotfix sigue su propio camino, el definido en REL-01.**
Por qué: la etapa de prueba solo protege si todo pasa por ella.
- ✅ Un arreglo urgente sigue el camino de hotfix y después se lleva a la rama de prueba para no perderlo.
- ❌ Mergear directo a la rama de producción «porque en staging ya se probó algo parecido».
