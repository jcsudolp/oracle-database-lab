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



## Entrada 1 — Parte A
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

## Entrada 2 — Parte B

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):** Sigue explicándome el paso a paso de la práctica, por favor.
- **Código recibido (el fragmento, o la ruta del archivo donde está):** 'scripts/lab6/01-detalle-alert-log.sql'
- **Dónde lo usé (parte, script o pregunta):** Parte B.1. Consulta complementaria para identificar los cuatro registros ORA- encontrados durante la lista de turno.
- **Propósito (para qué lo necesitaba):** Identificar el origen de los errores registrados y determinar si afectaban al funcionamiento de la base de datos.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Explicar personalmente los siguientes elementos: SELECT recupera las fechas y los mensajes; SYS_EXTRACT_UTC convierte las fechas a UTC; TO_CHAR establece su formato; V$DIAG_ALERT_EXT permite consultar el alert log; WHERE limita los resultados a las últimas 24 horas y a los mensajes que contienen ORA-; ORDER BY DESC los ordena cronológicamente del más reciente al más antiguo. La consulta es de solo lectura y no modifica la base de datos].
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** 'docs/bitacora/lab6/evidencia/script/20261203T132628Z_01-detalle-alert-log.script.log'

## Entrada 3 — Parte C

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):** Continua explicándome paso a paso la práctica, por favor.

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No se han generado scripts SQL adicionales. Se han utilizado los scripts originales proporcionados por el docente, con asistencia para su ejecución e interpretación.
- **Dónde lo usé (parte, script o pregunta):** Parte C. Apartados C.1, C.2 y C.3.
- **Propósito (para qué lo necesitaba):** Comprender la gestión de los parámetros de inicialización de Oracle, interpretar los errores provocados durante la práctica y distinguir entre el arranque de la instancia y la disponibilidad efectiva de una PDB.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** La asistencia permite interpretar la diferencia entre los parámetros persistentes y los efectivos en memoria. En la ejecución, db_files pasó a tener un valor de 250 en el SPFILE, mientras que en memoria conservó el valor de 200. Mediante RESET se recuperó la configuración original. También se analizó el comportamiento de FREEPDB1 en los estados MOUNTED, READ ONLY y READ WRITE, así como la restricción de acceso mediante RESTRICTED. Finalmente, se comprobó la utilidad de SAVE STATE para recuperar automáticamente la apertura de la PDB después de reiniciar la instancia.
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** Las ejecuciones propias relacionadas con la asistencia están documentadas en:
  - 'docs/bitacora/lab6/evidencia/script/20261203T140130Z_02-parametros.script.log'
  - 'docs/bitacora/lab6/evidencia/script/20261203T141157Z_02-estados-pdb.script.log'
  - 'docs/bitacora/lab6/evidencia/config/20261203T140922Z_02-init_desde_spfile.ora'
  - 'docs/bitacora/lab6/evidencia/config/20261203T140922Z_02-init_desde_memoria.ora'

## Entrada 4 — Parte D

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):**Continua explicándome paso a paso la práctica, por favor.
- **Código recibido (el fragmento, o la ruta del archivo donde está):** No se han generado scripts SQL ni Bash adicionales. Se han utilizado los scripts originales del docente, con asistencia para comprender su funcionamiento e interpretar los resultados.
- **Dónde lo usé (parte, script o pregunta):** Parte D. Apartados D.1, D.2 y D.3. Servicios, cuentas de aplicación, sesiones, procesos, transacciones y privilegios administrativos.
- **Propósito (para qué lo necesitaba):** Comprender la diferencia entre conexión, servicio, sesión, proceso y transacción, así como los mecanismos de intervención administrativa sobre una sesión de Oracle.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** La asistencia ha permitido analizar la creación y activación del servicio academia_app y la cuenta local APP_ACADEMIA. Se ha estudiado la relación entre V$SESSION, V$PROCESS y V$TRANSACTION, identificando en la ejecución el SID 53, el SERIAL# 50792 y el SPID 8545. También se ha analizado la diferencia entre CANCEL SQL y KILL SESSION: la primera operación conservó una transacción abierta, mientras que la segunda terminó la sesión y permitió recuperar el estado ACTIVO del estudiante 101. Finalmente, se han estudiado las diferencias de privilegios entre SYSOPER y SYSDBA.
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** Las ejecuciones propias relacionadas con la asistencia están documentadas en:
  - 'docs/bitacora/lab6/evidencia/script/20261203T143627Z_03-servicio.script.log'
  - 'docs/bitacora/lab6/evidencia/script/20261203T143643Z_03-cuenta-app.script.log'
  - 'docs/bitacora/lab6/evidencia/script/20261203T143943Z_03-sesiones.script.log'

## Entrada 5 — Parte E

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):** Continua explicándome paso a paso la práctica, por favor.

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No se han generado scripts SQL ni Bash adicionales. Se han empleado los scripts originales proporcionados, con asistencia para comprender su funcionamiento, interpretar los resultados y desarrollar los cálculos de rendimiento.
- **Dónde lo usé (parte, script o pregunta):** Parte E. Apartados E.1, E.2 y E.3. Perspectivas del diccionario, vistas dinámicas y medición de deltas.
- **Propósito (para qué lo necesitaba):** Comprender cómo influyen los privilegios y el contenedor en la visibilidad de los objetos de Oracle, aprender a localizar información en el diccionario y distinguir entre los contadores acumulados y el coste de una carga concreta.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** La asistencia ha permitido interpretar las diferencias entre las vistas USER_, ALL_, DBA_, CDB_ y V$. Se han comparado las tres perspectivas del diccionario, obteniendo 37 usuarios en la raíz y 47 en FREEPDB1, así como 17 y 10 datafiles visibles, respectivamente. También se ha analizado la diferencia entre las tablas fijas X$ y las vistas dinámicas V$ y GV$, además de la función de los sinónimos públicos. Finalmente, se ha estudiado el cálculo de deltas mediante dos mediciones separadas por una carga de diez recorridos de PEDIDO. El resultado ha sido de 53936 lecturas lógicas, con un promedio redondeado de 5394 por recorrido, un DB time de 0,29 segundos y un DB CPU de 0,28 segundos. La proximidad entre ambos tiempos indica que predominó el procesamiento frente a las esperas.
- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** Las ejecuciones propias relacionadas con la asistencia están documentadas en:
  - 'docs/bitacora/lab6/evidencia/script/20261203T151034Z_04-tres-miradas.script.log'
  - 'docs/bitacora/lab6/evidencia/spool/20261203T151055Z_04-diccionario.spool.log'
  - 'docs/bitacora/lab6/evidencia/script/20261203T151800Z_04-deltas.script.log'
