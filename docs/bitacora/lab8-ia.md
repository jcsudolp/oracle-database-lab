He leído la política de uso de IA de la asignatura.

# Declaración de uso de IA · Lab 8 · E021

<!--
CÓMO SE RELLENA (léelo y borra este comentario si quieres; el script de evaluación lo ignora)
- La PRIMERA línea es obligatoria y no se toca: «He leído la política de uso de IA de la asignatura.»
- Copia este archivo como docs/bitacora/lab8-ia.md (junto a lab8-respuestas.md) y pon tu código en el título.
  Cada laboratorio tiene el suyo: los de los Labs 6 y 7 no se tocan.
- Si NO has usado IA: deja solo la línea «No he usado IA.» y borra la entrada de ejemplo.
- Si la has usado: borra la línea «No he usado IA.» y escribe UNA entrada por cada uso, con los 7 campos.
  Un campo vacío es una entrada incompleta (D3: −0,5 por entrada).
- Preguntar a la IA como tutor o corregir la ortografía de un texto propio está permitido: decláralo también.
  Si no copiaste código, escribe «no aplica» en «Código recibido» y en «Evidencia de ejecución» (no cuentan como vacíos).
  Los demás campos son siempre obligatorios.
- Una entrada con TODOS los campos vacíos (la de ejemplo sin tocar) no cuenta: se ignora.
- El código copiado de una IA puntúa si lo EJECUTAS en tu contenedor, lo EXPLICAS con tus palabras,
  dices para qué lo usaste y adjuntas aquí el código y el prompt LITERAL.
-->


## Entrada 1
- **Herramienta:** ChatGPT 
- **Prompt (literal, copiado tal cual):**
```Al igual que en anteriores laboratorios, me gustaría que fueras paso a paso explicándome pedagógicamente que sucede para entender qué estoy haciendo.

```
- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
KIT="/mnt/c/Users/JUAN CARLOS/Desktop/repo-kit"

rsync -rvnc --itemize-changes \
  --exclude='.env' \
  --exclude='.git' \
  "$KIT/" \
  "$HOME/oracle-database-lab/"

rsync -rvc --itemize-changes \
  --exclude='.env' \
  --exclude='.git' \
  "$KIT/" \
  "$HOME/oracle-database-lab/"

sha256sum config/.env

```
- **Dónde lo usé (parte, script o pregunta):** 	Parte A, apartados A.1 a A.4
- **Propósito (para qué lo necesitaba):** Instruir en una comprensión pedagógica del laboratorio según su avance.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Ir paso a paso, explicando cómo se debe de ir por el laboratorio según instrucciones dadas ya en el PDF, y dar explicaciones en caso de cálculos y datos para poder disfrutar de la experiencia y saber lo que se está haciendo. Para, al final, pedirle que me recoja los pasos en un PDF para podermelo leer con mayor calma.
- **Evidencia de ejecución (archivo de docs/bitacora/lab8/evidencia con mi cabecera):**  - `docs/bitacora/lab8/evidencia/casos/20261219T170601Z_00_preparar.txt` — Preparación y comprobación del banco U8. 
