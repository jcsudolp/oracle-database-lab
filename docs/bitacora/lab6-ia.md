He leído la política de uso de IA de la asignatura.

# Declaración de uso de IA · Lab 6 · E021

<!--
CÓMO SE RELLENA (léelo y borra este comentario si quieres; el script de evaluación lo ignora)
- La PRIMERA línea es obligatoria y no se toca: «He leído la política de uso de IA de la asignatura.»
- Copia este archivo como docs/bitacora/lab6-ia.md (junto a lab6-respuestas.md) y pon tu código en el título.
  Cada laboratorio tiene el suyo: en el Lab 7 será docs/bitacora/lab7-ia.md.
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
- **Herramienta:ChatGPT**
- **Prompt (literal, copiado tal cual):** Por favor, quiero el seguimiento paso a paso de la práctica con las sucesivas explicaciones pedagógicas para poder aprender de lo que hago.
```text

```
- **Código recibido (el fragmento, o la ruta del archivo donde está):** Ninguno
```sql

```
- **Dónde lo usé (parte, script o pregunta):** Sucesivo desarrollo de la práctica. Parte A. Comprensión y planificación del laboratorio.
- **Propósito (para qué lo necesitaba):** Orientar mis ideas, no marearme ante la apariencia de densidad.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Explica los conceptos técnicos, facilita la interpretación del enunciado y permite comprender la finalidad de las operaciones antes de ejecutarlas.
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** No aplica para la consulta conceptual.

## Entrada 2

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):** Sigue explicándome el paso a paso de la práctica, por favor.
- **Código recibido (el fragmento, o la ruta del archivo donde está):** 'scripts/lab6/01-detalle-alert-log.sql'
- **Dónde lo usé (parte, script o pregunta):** Parte B.1. Consulta complementaria para identificar los cuatro registros ORA- encontrados durante la lista de turno.
- **Propósito (para qué lo necesitaba):** Identificar el origen de los errores registrados y determinar si afectaban al funcionamiento de la base de datos.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Explicar personalmente los siguientes elementos: SELECT recupera las fechas y los mensajes; SYS_EXTRACT_UTC convierte las fechas a UTC; TO_CHAR establece su formato; V$DIAG_ALERT_EXT permite consultar el alert log; WHERE limita los resultados a las últimas 24 horas y a los mensajes que contienen ORA-; ORDER BY DESC los ordena cronológicamente del más reciente al más antiguo. La consulta es de solo lectura y no modifica la base de datos].
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** 'docs/bitacora/lab6/evidencia/script/20261203T132628Z_01-detalle-alert-log.script.log'
