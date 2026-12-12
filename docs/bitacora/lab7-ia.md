He leído la política de uso de IA de la asignatura.

# Declaración de uso de IA · Lab 7 · E021

<!--
CÓMO SE RELLENA (léelo y borra este comentario si quieres; el script de evaluación lo ignora)
- La PRIMERA línea es obligatoria y no se toca: «He leído la política de uso de IA de la asignatura.»
- Copia este archivo como docs/bitacora/lab7-ia.md (junto a lab7-respuestas.md) y pon tu código en el título.
  Cada laboratorio tiene el suyo: el del Lab 6 (lab6-ia.md) no se toca.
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
- **Prompt (literal, copiado tal cual):** ``` Explícame el paso a paso, como en anteriores laboratorios, de manera pedagógi>```
- **Código recibido (el fragmento, o la ruta del archivo donde está)** No aplica
- **Dónde lo usé (parte, script o pregunta):** Parte A del Laboratorio 7
- **Propósito (para qué lo necesitaba):** Comprender y verificar las operaciones de preparación.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** 
- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):** Los archivos correspondientes a las operaciones ejecutadas.

## Entrada 2

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C01 observar
== Caso C01 ★ · Black Friday: más sesiones no es más rendimiento (cola de CPU y línea base)
>> 6.1/C01_pool-black-friday/observar.sql  ->  salidas/C01_observar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF
== Las tres tandas y la ley de Little (throughput × latencia media ≈ sesiones) ==

ETQ          SESIONES LLAMADAS_SEG MS_MEDIO CONCURRENCIA_LITTLE
---------- ---------- ------------ -------- -------------------
C01_N1              1         10.1     97.3                 1.0
C01_N2              2         20.0     99.4                 2.0
C01_N8              8         20.2    390.0                 7.9

3 rows selected.

== Lo que debes retener ==
1. «Va lento» se convierte en números: throughput (llamadas/s) y latencia (p95) desde la telemetría (SLI).
2. AAS > CPU_COUNT significa cola: el tiempo extra no es trabajo, es espera (resmgr:cpu quantum, ON CPU en cola).
3. Más sesiones no es más rendimiento cuando el recurso ya está saturado: se dimensiona el pool a la capacidad.
4. Antes de tocar el SQL se registra la línea base (sql_id, plan_hash, ms y gets por ejecución): t6 base ver
   evidencia: docs/bitacora/lab7/evidencia/casos/20261212T162955Z_C01_observar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica (consulta pedagógica de interpretación de resultados).

- **Dónde lo usé (parte, script o pregunta):** Parte B del Laboratorio 7.

- **Propósito (para qué lo necesitaba):** Comprender los resultados experimentales, comprobar la ley de Little y evaluar la eficacia del dimensionamiento del pool de conexiones.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** La consulta me ha permitido comprender la ley de Little mediante los resultados obtenidos en mi entorno. He relacionado el número de llamadas por segundo con la latencia media, convirtiendo previamente los milisegundos a segundos. De esta manera, he podido comprobar la correspondencia entre la concurrencia calculada y el número de sesiones ejecutadas, así como comprender por qué utilizar dos sesiones resulta más eficiente que utilizar ocho en este experimento.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):** No aplica (consulta pedagógica).
