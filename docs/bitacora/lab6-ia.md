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

## Entrada 6 — Parte F. Almacenamiento, cuotas y gestión del espacio

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual): Continua explicándome paso a paso la práctica, por favor. [Reitero, debido a que también añado las respuestas que me da cada paso para ver si voy bien y qué significa lo que estoy haciendo, siendo consciente de cada apso realizado]
.
- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Se han utilizado los scripts originales proporcionados.
- **Dónde lo usé (parte, script o pregunta):** Parte F. Apartados F.1, F.2 y F.3.
- **Propósito (para qué lo necesitaba):** Comprender la administración del almacenamiento de Oracle, distinguir entre el espacio asignado, libre y máximo de un tablespace, interpretar los errores relacionados con las cuotas de usuario y comprender el funcionamiento de la asignación reanudable y la recuperación de espacio.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** La asistencia se ha centrado en comprender e interpretar los resultados de la creación del tablespace 'TBS_ACADEMIA_HIST', con un tamaño inicial de 10 MiB, un crecimiento de 5 MiB y un máximo de 40 MiB. Se han estudiado los errores ORA-01950, ORA-01536 y ORA-30041, así como la diferencia entre la capacidad del tablespace y la cuota del propietario del segmento. Posteriormente, se ha analizado la asignación reanudable, mediante la cual se ha conseguido completar una carga de 20000 filas tras ampliar la cuota de 'CARGA_HIST' de 2 a 30 MiB. Finalmente, se ha estudiado el comportamiento de la HWM, comprobando que la eliminación de 18000 filas no redujo los 2944 bloques asignados al segmento. Mediante 'SHRINK SPACE' se ha reducido su tamaño a 304 bloques, recuperando 2640 bloques, equivalentes a 20,625 MiB.
- **Evidencia de ejecución:** No aplica para la asistencia exclusivamente conceptual.

## Entrada 6.1 — Parte F. Diagnóstico complementario de la asignación reanudable

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):** Salida de '05-resumable.sh' y mensaje posterior con las marcas temporales recuperadas del alert log.
- **Código recibido (el fragmento, o la ruta del archivo donde está):**

'''bash
docker exec "$CONT_NAME" bash -c \
  'grep -a -i -B 3 -A 3 "resumable session.*carga-historico" /opt/oracle/diag/rdbms/free/FREE/trace/alert_FREE.log | tail -25'
'''

'''bash
(
  source scripts/ops/cabecera.sh "05-detalle-resumable" || exit 2

  docker exec "$CONT_NAME" bash -c \
    'grep -a -i -B 3 -A 3 "resumable session.*carga-historico" /opt/oracle/diag/rdbms/free/FREE/trace/alert_FREE.log | tail -25'
) | tee "$EVID_LAB6/script/$(ts)_05-detalle-resumable.script.log"
'''

- **Dónde lo usé (parte, script o pregunta):** Parte F.2. Asignación reanudable. Consulta complementaria para la pregunta de comprobación 13.
- **Propósito (para qué lo necesitaba):** Determinar la duración efectiva de la suspensión de la sentencia, diferenciándola del tiempo total de ejecución y del timeout configurado, y conservar una evidencia adicional con las marcas temporales originales de Oracle.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** El comando 'docker exec' permite ejecutar una consulta sobre el alert log dentro del contenedor de Oracle. Mediante 'grep' se localizan los mensajes asociados a la sesión reanudable 'carga-historico'. La opción '-a' permite tratar el archivo como texto, '-i' ignora las diferencias entre mayúsculas y minúsculas, y las opciones '-B 3' y '-A 3' recuperan tres líneas anteriores y posteriores a cada coincidencia. El comando 'tail -25' limita la salida a las últimas 25 líneas del resultado. El segundo comando incorpora la cabecera de identificación mediante 'cabecera.sh' y guarda la salida utilizando 'tee'. Con las marcas temporales obtenidas se ha calculado una duración de suspensión de 14,013385 segundos, desde las 15:39:27.924519 hasta las 15:39:41.937904 UTC. También se ha comprobado el crecimiento automático del datafile desde 10 hasta 40 MiB, respetando el límite establecido mediante 'MAXSIZE'. La consulta no modifica la base de datos.
- **Evidencia de ejecución:** 'docs/bitacora/lab6/evidencia/script/20261203T160200Z_05-detalle-resumable.script.log'

## Entrada 7 — Parte G. Gobierno del acceso, perfiles, roles y cuentas nominales

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):** A parte de "Continua explicándome paso a paso la práctica, por favor.
", se han incorporado (como anteriores veces con sus fases) las transcripciones originales correspondientes a las ejecuciones de '06-gobierno-acceso.sh', '06-probar-acceso.sh' y '06-cascada.sh', así como la consulta «Me he quedado raro al ver tanto error».
- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica para la asistencia exclusivamente conceptual. Se han utilizado los scripts originales proporcionados.
- **Dónde lo usé (parte, script o pregunta):** Parte G. Apartados G.1, G.2 y G.3. Perfiles de seguridad, roles funcionales, cuentas nominales, mínimo privilegio y revocación en cascada.
- **Propósito (para qué lo necesitaba):** Comprender la administración de usuarios y privilegios en Oracle, interpretar los parámetros de los perfiles de seguridad, identificar los errores esperados durante las pruebas de acceso y distinguir el comportamiento de WITH ADMIN OPTION y WITH GRANT OPTION.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Desarrollar personalmente la explicación a partir de los siguientes resultados obtenidos:
  - El perfil DEFAULT permite 10 intentos incorrectos de autenticación y establece una vigencia de contraseña de 180 días.
  - PRF_PERSONAS reduce estos límites a 3 intentos y 90 días, respectivamente.
  - La función de verificación rechaza una contraseña débil mediante ORA-28003 y ORA-20000.
  - ANA_GARCIA hereda los permisos del rol de lectura mediante el rol de secretaría y puede consultar 20.000 estudiantes y 60.000 matrículas.
  - Puede modificar la columna ESTADO, pero no NOMBRES ni eliminar estudiantes, obteniendo ORA-41900.
  - APP_ACADEMIA continúa funcionando mediante su rol y consulta 17.600 estudiantes activos.
  - La retirada del permiso temporal de inserción sobre el histórico se comprueba mediante ORA-00942.
  - Tres intentos de autenticación incorrectos provocan el estado LOCKED(TIMED), seguido de la recuperación del estado OPEN mediante el desbloqueo administrativo.
  - El experimento de revocación demuestra que U6_B conserva CREATE SESSION, pero pierde SELECT sobre ACA_ASIGNATURAS por la revocación en cascada. Finalmente, ambos usuarios temporales se eliminan.
- **Evidencia de ejecución:** No aplica para la asistencia exclusivamente conceptual.
