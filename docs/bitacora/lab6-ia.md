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
- **Herramienta:** ChatGPT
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
- **Prompt (literal, copiado tal cual):** Continua explicándome paso a paso la práctica, por favor. [Reitero, debido a que también añado las respuestas que me da cada paso para ver si voy bien y qué significa lo que estoy haciendo, siendo consciente de cada apso realizado]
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
- **Evidencia de ejecución:** 'docs/bitacora/lab6/evidencia/script/20261203T160159Z_05-detalle-resumable.script.log'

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

## Entrada 8 — Parte H. Objetos, memoria, archivos críticos y ADR

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):** Continua explicándome paso a paso la práctica, por favor.
 + Ejecuciones de '07-objetos.sql', '07-memoria.sql', '07-archivos-criticos.sql' y '07-adr-trazas.sh'.
- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica para la asistencia conceptual. Se han utilizado los scripts originales proporcionados.
- **Dónde lo usé (parte, script o pregunta):** Parte H. Apartados H.1, H.2, H.3 y H.4. Preguntas de comprobación 17, 18 y 19.
- **Propósito (para qué lo necesitaba):** Comprender las dependencias entre objetos de Oracle, los mecanismos de invalidación y recompilación, la gestión de memoria, el inventario de archivos críticos y el diagnóstico de sesiones mediante ADR y TKPROF.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Redactar personalmente la explicación a partir de los siguientes resultados:
  - La incorporación de TELEFONO no invalida ningún objeto. La ampliación de EMAIL_INSTITUCIONAL invalida V_CONTACTO_LAB6 y la ampliación de NOMBRES invalida V_ACTIVOS_LAB6 y la función dependiente.
  - La recompilación automática recupera los objetos necesarios para ejecutar la función y UTL_RECOMP permite recuperar los restantes.
  - ALTER TABLE MOVE deja el índice UNUSABLE y REBUILD ONLINE lo devuelve a VALID.
  - Se eliminan 2,5 MiB de objetos de prueba de la papelera y se finaliza con cero objetos inválidos de negocio.
  - Los advisors estiman que duplicar la SGA no mejoraría el DB time ni las lecturas físicas. Para la PGA se estiman cuatro sobreasignaciones a 128 y 256 MiB, frente a cero a 384 MiB.
  - Se comprueba la existencia de tres control files, seis miembros de redo y una FRA ocupada en aproximadamente un 7,67 %.
  - El ADR presenta 44 incidentes agrupados bajo un único problema ORA-00800, relacionado con el establecimiento de prioridad de procesos.
  - Mediante DBMS_MONITOR y TKPROF se comprueba que la consulta de estudiantes activos necesita 247 lecturas lógicas, ninguna lectura física y devuelve una fila con el valor 17.600.
- **Evidencia de ejecución:** No aplica para la asistencia exclusivamente conceptual.

## Entrada 8.1 — Parte H.3. Verificación complementaria de la persistencia de archivos críticos

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):** Salida del inventario de archivos críticos, el listado del directorio dbs y las sucesivas comprobaciones de persistencia.
- **Código recibido (el fragmento, o la ruta del archivo donde está):**

'''bash
docker inspect oralab-26ai --format '{{range .Mounts}}{{println .Type .Name .Source "->" .Destination}}{{end}}'

docker exec oralab-26ai ls -lh \
  /opt/oracle/oradata/dbconfig/FREE/

grep -nE 'extras|spfile|password|pwfile|readlink' \
  scripts/ops/backup-estado.sh

docker exec oralab-26ai ls -lh \
  /opt/oracle/oradata/dbconfig/FREE/dbs/

docker exec oralab-26ai bash -c '
for f in spfileFREE.ora orapwFREE; do
  echo "== $f =="
  for d in /opt/oracle/product/26ai/dbhomeFree/dbs /opt/oracle/oradata/dbconfig/FREE/dbs; do
    if [ -f "$d/$f" ]; then
      sha256sum "$d/$f"
    else
      echo "No existe: $d/$f"
    fi
  done
done'

sed -n '25,65p' scripts/ops/backup-estado.sh

grep -iE 'spfile|pwfile|password|orapw' \
  backups/20261203T124352Z_lab6-inicio/inventario.txt

cat backups/20261203T124352Z_lab6-inicio/extras.lst
'''

Código complementario para conservar la evidencia:

'''bash
(
  source scripts/ops/cabecera.sh "07-persistencia-criticos" || exit 2

  echo "== Volumen persistente =="
  docker inspect "$CONT_NAME" --format '{{range .Mounts}}{{println .Type .Name .Source "->" .Destination}}{{end}}'

  echo "== Comparacion de archivos criticos =="
  docker exec "$CONT_NAME" bash -c '
  for f in spfileFREE.ora orapwFREE; do
    echo "== $f =="
    if cmp -s "/opt/oracle/product/26ai/dbhomeFree/dbs/$f" "/opt/oracle/oradata/dbconfig/FREE/dbs/$f"; then
      echo "OK: contenido identico"
    else
      echo "ATENCION: archivos diferentes o no accesibles"
    fi
  done'

  echo "== Cobertura del respaldo =="
  sed -n '25,65p' scripts/ops/backup-estado.sh

  echo "== Inventario del respaldo inicial =="
  grep -iE 'spfile|pwfile|password|orapw' \
    backups/20261203T124352Z_lab6-inicio/inventario.txt

  echo "== Archivos externos inventariados =="
  cat backups/20261203T124352Z_lab6-inicio/extras.lst
) | tee "$EVID_LAB6/script/$(ts)_07-persistencia-criticos.script.log"
'''

- **Dónde lo usé (parte, script o pregunta):** Parte H.3. Inventario de archivos críticos y comprobación complementaria de su persistencia.
- **Propósito (para qué lo necesitaba):** Investigar la diferencia entre nuestra instalación y la del profesor, dado que SPFILE y password file aparecían como archivos ordinarios en lugar de enlaces simbólicos. Comprobar la existencia de archivos equivalentes dentro del volumen persistente sin modificar la configuración de Oracle.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Desarrollar personalmente la explicación considerando que docker inspect identifica los montajes del contenedor; ls permite comprobar la existencia de los archivos; sha256sum permite comparar sus huellas digitales; cmp -s compara directamente su contenido sin mostrarlo; grep y sed permiten inspeccionar el inventario y la lógica del respaldo; cabecera.sh incorpora la identificación del alumno y de la base de datos, mientras que tee conserva la evidencia. La ejecución confirma que spfileFREE.ora y orapwFREE tienen contenido idéntico al de sus correspondientes archivos dentro de oralab-26ai-data. También permite comprobar que backup-estado.sh contempla los archivos inventariados que se encuentren fuera del volumen. No se modifica la base de datos, no se ejecuta una restauración y no se demuestra el mecanismo de sincronización de los archivos.
- **Evidencia de ejecución:** 'docs/bitacora/lab6/evidencia/script/20261203T163943Z_07-persistencia-criticos.script.log'

## Entrada 9 — Parte I. Guardia nocturna y resolución de incidencias

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):**  A parte de "Continua explicándome paso a paso la práctica, por favor." se van incorporando las consultas y salidas de terminal originales relacionadas con la interpretación de los tres incidentes.

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica para la asistencia exclusivamente conceptual. Los comandos complementarios se detallan en las siguientes entradas.

- **Dónde lo usé (parte, script o pregunta):** Parte I. Comprensión, diagnóstico y resolución de los incidentes INC-601, INC-602 e INC-603.

- **Propósito (para qué lo necesitaba):** Comprender las diferencias entre un bloqueo de sesión, la indisponibilidad de un servicio y el bloqueo administrativo de una cuenta.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Facilita la interpretación de las vistas de diagnóstico de Oracle, la identificación del componente afectado y la comprensión de las diferencias entre un bloqueo de sesión, un servicio detenido y una cuenta bloqueada. Permite comprender la importancia de intervenir únicamente sobre el elemento afectado, evitando actuaciones innecesarias sobre toda la instancia.

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** No aplica para la asistencia exclusivamente conceptual.


## Entrada 9.1 — Parte I.2. Intervención y validación del incidente INC-601

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):** Salida original del segundo diagnóstico

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

  '''bash
  (
    source scripts/ops/cabecera.sh "08-inc601-intervencion" || exit 2

    docker exec -i "$CONT_NAME" sqlplus -s -L / as sysdba <<'SQL'
  SET LINESIZE 150 PAGESIZE 50
  WHENEVER SQLERROR EXIT SQL.SQLCODE

  ALTER SESSION SET CONTAINER = FREEPDB1;

  DECLARE
    n NUMBER;
  BEGIN
    SELECT COUNT(*) INTO n
    FROM v$session b
    JOIN v$session w ON w.blocking_session = b.sid
    WHERE b.sid = 57
      AND b.serial# = 52303
      AND b.username = 'APP_ACADEMIA'
      AND w.sid = 176
      AND w.serial# = 26072
      AND w.username = 'ANA_GARCIA';

    IF n = 1 THEN
      EXECUTE IMMEDIATE
        'ALTER SYSTEM KILL SESSION ''57,52303'' IMMEDIATE';
    ELSE
      RAISE_APPLICATION_ERROR(-20001,
        'El bloqueo original ya no esta presente');
    END IF;
  END;
  /
  EXIT
  SQL
  ) 2>&1 | tee "$EVID_LAB6/script/$(ts)_08-inc601-intervencion.script.log"
  '''

  Código complementario de validación:

  '''bash
  (
    source scripts/ops/cabecera.sh "08-inc601-validacion" || exit 2

    source config/.env

    printf 'CONNECT app_academia/"%s"@//localhost:%s/academia_app\nSET LINESIZE 120\nSELECT estudiante_id, estado FROM admin_academia.aca_estudiantes WHERE estudiante_id = 101;\nEXIT\n' \
      "$APP_ACADEMIA_PWD" "$PORT_DB" | sql -S /nolog
  ) 2>&1 | tee "$EVID_LAB6/script/$(ts)_08-inc601-validacion.script.log"
  '''

- **Dónde lo usé (parte, script o pregunta):** Parte I.2. Resolución del incidente INC-601.

- **Propósito (para qué lo necesitaba):** Verificar que la sesión bloqueadora seguía siendo la misma antes de terminarla y comprobar posteriormente el estado del estudiante 101.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Comprueba mediante V$SESSION que los identificadores SID y SERIAL# corresponden a las sesiones implicadas en el bloqueo. Mediante una condición IF, termina la sesión bloqueadora únicamente si continúa existiendo la relación de bloqueo previamente identificada. En caso contrario, devuelve un error controlado para evitar una intervención incorrecta. Finalmente, consulta el estado del estudiante 101 para comprobar la recuperación.

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):**
  - 'docs/bitacora/lab6/evidencia/script/20261203T170859Z_08-inc601-intervencion.script.log'
  - 'docs/bitacora/lab6/evidencia/script/20261203T170917Z_08-inc601-validacion.script.log'


## Entrada 9.2 — Parte I.3. Diagnóstico y recuperación del servicio academia_app

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):** Diagnóstico y lista de turno

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

  Comprobación inicial del listener:

  '''bash
  (
    source scripts/ops/cabecera.sh "08-inc602-listener-antes" || exit 2
    docker exec "$CONT_NAME" lsnrctl status
  ) 2>&1 | tee "$EVID_LAB6/script/$(ts)_08-inc602-listener-antes.script.log"
  '''

  Reproducción del error ORA-12514:

  '''bash
  (
    source scripts/ops/cabecera.sh "08-inc602-app-antes" || exit 2

    source config/.env

    printf 'WHENEVER SQLERROR EXIT SQL.SQLCODE\nCONNECT app_academia/"%s"@//localhost:%s/academia_app\nSELECT 1 FROM dual;\nEXIT\n' \
      "$APP_ACADEMIA_PWD" "$PORT_DB" | sql -S /nolog
  ) 2>&1 | tee "$EVID_LAB6/script/$(ts)_08-inc602-app-antes.script.log"
  '''

  Intervención administrativa:

  '''bash
  (
    source scripts/ops/cabecera.sh "08-inc602-intervencion" || exit 2

    docker exec -i "$CONT_NAME" sqlplus -s -L / as sysdba <<'SQL'
  WHENEVER SQLERROR EXIT SQL.SQLCODE
  SET FEEDBACK ON

  ALTER SESSION SET CONTAINER = FREEPDB1;

  EXEC DBMS_SERVICE.START_SERVICE('academia_app');

  ALTER SYSTEM REGISTER;

  ALTER PLUGGABLE DATABASE SAVE STATE;

  EXIT
  SQL
  ) 2>&1 | tee "$EVID_LAB6/script/$(ts)_08-inc602-intervencion.script.log"
  '''

  Comprobación posterior del listener:

  '''bash
  (
    source scripts/ops/cabecera.sh "08-inc602-listener-despues" || exit 2
    docker exec "$CONT_NAME" lsnrctl status
  ) 2>&1 | tee "$EVID_LAB6/script/$(ts)_08-inc602-listener-despues.script.log"
  '''

  Validación funcional:

  '''bash
  (
    source scripts/ops/cabecera.sh "08-inc602-validacion" || exit 2

    source config/.env

    printf 'WHENEVER SQLERROR EXIT SQL.SQLCODE\nCONNECT app_academia/"%s"@//localhost:%s/academia_app\nSELECT SYS_CONTEXT('\''USERENV'\'','\''SERVICE_NAME'\'') AS servicio FROM dual;\nSELECT COUNT(*) AS activos FROM admin_academia.aca_estudiantes WHERE estado = '\''ACTIVO'\'';\nEXIT\n' \
      "$APP_ACADEMIA_PWD" "$PORT_DB" | sql -S /nolog
  ) 2>&1 | tee "$EVID_LAB6/script/$(ts)_08-inc602-validacion.script.log"
  '''

- **Dónde lo usé (parte, script o pregunta):** Parte I.3. Resolución del incidente INC-602.

- **Propósito (para qué lo necesitaba):** Comprobar la ausencia del servicio en el listener, reproducir el error comunicado por la aplicación, recuperar el servicio y verificar su funcionamiento.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Comprueba el estado del listener mediante lsnrctl status y reproduce el error ORA-12514 desde la aplicación. La sentencia DBMS_SERVICE.START_SERVICE arranca el servicio afectado, mientras que ALTER SYSTEM REGISTER solicita su registro inmediato en el listener. SAVE STATE conserva el estado de apertura de la PDB. Finalmente, se comprueba la disponibilidad del servicio mediante una conexión real de APP_ACADEMIA y una consulta que devuelve 17.600 estudiantes activos.

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):**
  - 'docs/bitacora/lab6/evidencia/script/20261203T171303Z_08-inc602-listener-antes.script.log'
  - 'docs/bitacora/lab6/evidencia/script/20261203T171308Z_08-inc602-app-antes.script.log'
  - 'docs/bitacora/lab6/evidencia/script/20261203T171322Z_08-inc602-intervencion.script.log'
  - 'docs/bitacora/lab6/evidencia/script/20261203T171337Z_08-inc602-listener-despues.script.log'
  - 'docs/bitacora/lab6/evidencia/script/20261203T171341Z_08-inc602-validacion.script.log'


## Entrada 9.3 — Parte I.4. Desbloqueo y validación de la cuenta APP_ACADEMIA

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):** Mensaje original con el diagnóstico y la lista de turno

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

  Reproducción del error ORA-28000:

  '''bash
  (
    source scripts/ops/cabecera.sh "08-inc603-app-antes" || exit 2

    source config/.env

    printf 'WHENEVER SQLERROR EXIT SQL.SQLCODE\nCONNECT app_academia/"%s"@//localhost:%s/academia_app\nSELECT 1 FROM dual;\nEXIT\n' \
      "$APP_ACADEMIA_PWD" "$PORT_DB" | sql -S /nolog
  ) 2>&1 | tee "$EVID_LAB6/script/$(ts)_08-inc603-app-antes.script.log"
  '''

  Intervención administrativa:

  '''bash
  (
    source scripts/ops/cabecera.sh "08-inc603-intervencion" || exit 2

    docker exec -i "$CONT_NAME" sqlplus -s -L / as sysdba <<'SQL'
  WHENEVER SQLERROR EXIT SQL.SQLCODE
  SET FEEDBACK ON
  SET LINESIZE 150

  ALTER SESSION SET CONTAINER = FREEPDB1;

  SELECT username, account_status, profile
  FROM dba_users
  WHERE username = 'APP_ACADEMIA';

  ALTER USER app_academia ACCOUNT UNLOCK;

  SELECT username, account_status, profile
  FROM dba_users
  WHERE username = 'APP_ACADEMIA';

  EXIT
  SQL
  ) 2>&1 | tee "$EVID_LAB6/script/$(ts)_08-inc603-intervencion.script.log"
  '''

  Validación funcional:

  '''bash
  (
    source scripts/ops/cabecera.sh "08-inc603-validacion" || exit 2

    source config/.env

    printf 'WHENEVER SQLERROR EXIT SQL.SQLCODE\nCONNECT app_academia/"%s"@//localhost:%s/academia_app\nSELECT USER AS usuario FROM dual;\nSELECT SYS_CONTEXT('\''USERENV'\'','\''SERVICE_NAME'\'') AS servicio FROM dual;\nSELECT COUNT(*) AS activos FROM admin_academia.aca_estudiantes WHERE estado = '\''ACTIVO'\'';\nEXIT\n' \
      "$APP_ACADEMIA_PWD" "$PORT_DB" | sql -S /nolog
  ) 2>&1 | tee "$EVID_LAB6/script/$(ts)_08-inc603-validacion.script.log"
  '''

- **Dónde lo usé (parte, script o pregunta):** Parte I.4. Resolución del incidente INC-603.

- **Propósito (para qué lo necesitaba):** Comprender la diferencia entre un bloqueo administrativo y uno temporal, desbloquear la cuenta afectada y verificar que las credenciales existentes continuaban funcionando.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Consulta DBA_USERS para comprobar el estado inicial de la cuenta APP_ACADEMIA. Mediante ALTER USER ACCOUNT UNLOCK se desbloquea exclusivamente dicha cuenta, sin modificar su contraseña, perfil ni privilegios. Una segunda consulta comprueba el cambio de LOCKED a OPEN. Finalmente, se verifica la autenticación, el servicio utilizado y la recuperación de los 17.600 estudiantes activos.

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):**
  - 'docs/bitacora/lab6/evidencia/script/20261203T171530Z_08-inc603-app-antes.script.log'
  - 'docs/bitacora/lab6/evidencia/script/20261203T171537Z_08-inc603-intervencion.script.log'
  - 'docs/bitacora/lab6/evidencia/script/20261203T171549Z_08-inc603-validacion.script.log'


## Entrada 9.4 — Parte I.5. Asistencia documental y revisión del Markdown

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):** ¿Podrías indicarme como mejorar esto con markdown?

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica para la ejecución de código en Oracle.

- **Dónde lo usé (parte, script o pregunta):** Parte I.5. Documento 'docs/bitacora/lab6-guardia.md'.

- **Propósito (para qué lo necesitaba):** Organizar los resultados obtenidos durante los tres incidentes, estudiar su interpretación técnica y revisar la presentación del documento Markdown.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Ayuda a organizar los resultados técnicos de los tres incidentes y proporciona explicaciones y material de referencia para comprender los postmortems. También facilita la revisión gramatical y la corrección del formato Markdown, especialmente la jerarquía de las listas, las sangrías, los bloques SQL y la presentación general del documento en GitHub.

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** No aplica para la asistencia documental.


## Entrada 9.5 — Parte I.5. Comprobaciones complementarias de evidencias y documentación

- **Herramienta:** ChatGPT.
- **Prompt (literal, copiado tal cual):** Resultados de la guardia y la posterior creación del documento lab6-guardia.md.'''

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

  '''bash
  ls -lh "$EVID_LAB6/script/"*_08-*

  head -n 2 "$EVID_LAB6/script/"*_08-*

  find "$EVID_LAB6/script" -maxdepth 1 \
    -type f -name '*_08-*.script.log' | wc -l

  bash scripts/ops/ro.sh scripts/ops/turno.sql \
    | tee "$EVID_LAB6/script/$(ts)_08-guardia-final.script.log"

  ls -lh docs/bitacora/lab6-guardia.md

  grep '^## INC-' docs/bitacora/lab6-guardia.md

  grep -Ec '^- \*\*(Detección|Impacto|Diagnóstico|Causa raíz|Intervención|Validación|Acción preventiva):\*\*' \
    docs/bitacora/lab6-guardia.md

  git status -sb

  grep '^## Entrada' docs/bitacora/lab6-ia.md
  '''

- **Dónde lo usé (parte, script o pregunta):** Parte I.5. Comprobaciones posteriores a la resolución de los tres incidentes.

- **Propósito (para qué lo necesitaba):** Verificar la existencia de las evidencias, comprobar el estado operativo de Oracle después de la guardia y revisar la estructura de los documentos antes del commit.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Mediante ls se comprueba la existencia de los archivos y mediante head se verifican sus cabeceras. Los comandos find y wc permiten localizar y contabilizar las evidencias generadas. grep comprueba los títulos de los incidentes y contabiliza los campos obligatorios de los postmortems. El script turno.sql verifica el estado operativo de Oracle después de la guardia y tee conserva su salida como evidencia. Finalmente, git status permite comprobar los archivos pendientes de incorporar al repositorio.

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):**
  - 'docs/bitacora/lab6/evidencia/script/20261203T171731Z_08-guardia-final.script.log'
  - Salidas de terminal correspondientes al inventario de evidencias, la comprobación de los tres títulos y los 21 campos obligatorios. Estas últimas comprobaciones se realizaron directamente en Bash, sin generar un archivo de evidencia independiente.

## Entrada 10 — Parte J.1. Interpretación de la verificación final

- **Herramienta:** ChatGPT.

- **Prompt (literal, copiado tal cual):** Salida completa de la ejecución de '09-verificacion-final.sh'.

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica para la interpretación exclusivamente conceptual de los resultados del script original proporcionado.

- **Dónde lo usé (parte, script o pregunta):** Parte J.1. Verificación final del Laboratorio 6 mediante 'scripts/lab6/09-verificacion-final.sh'.

- **Propósito (para qué lo necesitaba):** Interpretar los resultados de la verificación final, comprobar que la base de datos se encontraba en el estado esperado y diferenciar los posibles errores técnicos de los documentales.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Facilita la interpretación de las comprobaciones realizadas por el script de verificación final. Todas las comprobaciones técnicas de Oracle resultaron satisfactorias, incluyendo el estado de la PDB, los servicios, las cuentas, los roles, las cuotas, los objetos y la resolución de los incidentes. Se localizaron dos fallos correspondientes al criterio D3 de la declaración de IA, relacionados con el reconocimiento de los campos Herramienta y Prompt de las entradas 1 y 6.

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** No aplica para la asistencia exclusivamente conceptual. La salida original que se interpretó se encuentra en:

  - [Primera verificación final](lab6/evidencia/script/20261203T190154Z_09-verificacion-final.script.log)


## Entrada 10.1 — Parte J.1. Corrección de los errores de formato de la declaración de IA

- **Herramienta:** ChatGPT.

- **Prompt (literal, copiado tal cual):** Salidas de terminal correspondientes a las entradas 1 y 6 de 'lab6-ia.md' y a la ejecución de 'autoria.py', en la que se identificaron los dos fallos D3.

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

  Localización de las entradas afectadas:

  '''bash
  grep -A 12 '^## Entrada 1 —' docs/bitacora/lab6-ia.md

  grep -A 15 '^## Entrada 6 —' docs/bitacora/lab6-ia.md
  '''

  Corrección del formato Markdown:

  '''bash
  sed -i 's/^\- \*\*Herramienta:ChatGPT\*\*$/- **Herramienta:** ChatGPT/' \
    docs/bitacora/lab6-ia.md

  sed -i 's/^\- \*\*Prompt (literal, copiado tal cual): /- **Prompt (literal, copiado tal cual):** /' \
    docs/bitacora/lab6-ia.md
  '''

  Comprobación de las modificaciones:

  '''bash
  git --no-pager diff -- docs/bitacora/lab6-ia.md
  '''

  Nueva ejecución del verificador de autoría:

  '''bash
  python3 scripts/ops/autoria.py --repo . \
    --alumno E021 --desde lab5-final
  '''

- **Dónde lo usé (parte, script o pregunta):** Parte J.1. Corrección de los campos de las entradas 1 y 6 del documento 'docs/bitacora/lab6-ia.md'.

- **Propósito (para qué lo necesitaba):** Corregir los errores de sintaxis Markdown que impedían al verificador reconocer correctamente dos campos de la declaración de IA, sin modificar el contenido de los mensajes declarados.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Mediante grep se localizaron las entradas afectadas. Los comandos sed corrigieron los delimitadores de negrita de los campos Herramienta y Prompt. Posteriormente, git diff permitió comprobar que únicamente se habían modificado las dos líneas afectadas. Finalmente, se ejecutó nuevamente el script autoria.py, obteniendo todas las comprobaciones automáticas con resultado OK y eliminando los dos fallos D3 anteriormente detectados.

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** Salidas de terminal correspondientes a la corrección mediante sed, las diferencias mostradas por Git y la nueva ejecución de autoria.py. No se generó un archivo de evidencia independiente para estas operaciones.


## Entrada 10.2 — Parte J.2. Preparación del material de estudio y revisión de las preguntas

- **Herramienta:** ChatGPT.

- **Prompt (literal, copiado tal cual):** ¿Puedes reunir todas las preguntas con el markdown limpio para poderlas responder?

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica como código de ejecución de Oracle. La IA generó el documento Markdown 'lab6-preguntas.md', con los enunciados, las soluciones razonadas, las explicaciones técnicas y las referencias a las evidencias del laboratorio.

- **Dónde lo usé (parte, script o pregunta):** Parte J.2. Preguntas de comprobación, preguntas tipo examen intercaladas y simulacro de certificación 1Z0-182. El material generado se utilizó durante la preparación de 'docs/bitacora/lab6-respuestas.md'.

- **Propósito (para qué lo necesitaba):** Reunir en un único documento las preguntas del laboratorio y el material explicativo, relacionándolos con los resultados obtenidos durante las partes A-I para facilitar el estudio y la preparación del control de autoría.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** La asistencia permitió recopilar las 20 preguntas de comprobación, las 9 preguntas tipo examen intercaladas y las 22 preguntas del simulacro de certificación, sumando un total de 51 preguntas. El documento generado sirvió de base para la preparación del archivo de respuestas.

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** No aplica como ejecución SQL. El resultado documental de la asistencia fue 'lab6-preguntas.md'. Las referencias técnicas remiten a los archivos de evidencia originales obtenidos durante la práctica.


## Entrada 10.3 — Parte J.2. Incorporación y comprobación del documento de respuestas

- **Herramienta:** ChatGPT.

- **Prompt (literal, copiado tal cual):** ¿Podrías recordarme como introduzco el archivo?

  Se incluyen también los mensajes posteriores con las salidas de terminal correspondientes a la incorporación del documento, el recuento de las preguntas y la comprobación de las evidencias. Se deben conservar dichos mensajes originales.

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

  Incorporación del documento desde Windows al repositorio de Ubuntu:

  '''bash
  cp -i "/mnt/c/Users/JUAN CARLOS/Desktop/lab6-preguntas.md" \
    docs/bitacora/lab6-respuestas.md
  '''

  Comprobación inicial del documento:

  '''bash
  ls -lh docs/bitacora/lab6-respuestas.md

  wc -l docs/bitacora/lab6-respuestas.md

  head -n 15 docs/bitacora/lab6-respuestas.md

  git status -sb
  '''

  Recuento de las preguntas:

  '''bash
  grep -Ec '^#### [0-9]+\.' docs/bitacora/lab6-respuestas.md

  grep -Ec '^#{3,4} [B-H][0-9]+\.' docs/bitacora/lab6-respuestas.md

  grep -Ec '^#{3,4} S[0-9]+\.' docs/bitacora/lab6-respuestas.md
  '''

  Localización de las preguntas intercaladas:

  '''bash
  grep -nE '^#{1,6}.*(B1|C1|C2|D1|E1|F1|G1|G2|H1)' \
    docs/bitacora/lab6-respuestas.md
  '''

  Comprobación de los enlaces relativos a las evidencias:

  '''bash
  python3 - <<'PY'
  from pathlib import Path
  import re

  doc = Path("docs/bitacora/lab6-respuestas.md")
  texto = doc.read_text(encoding="utf-8")
  enlaces = re.findall(r'\]\((lab6/evidencia/[^)]+)\)', texto)
  faltantes = []

  for enlace in sorted(set(enlaces)):
      if not (doc.parent / enlace).is_file():
          faltantes.append(enlace)

  print("Referencias encontradas:", len(enlaces))
  print("Archivos distintos:", len(set(enlaces)))
  print("Archivos inexistentes:", len(faltantes))

  for enlace in faltantes:
      print("[FALLO]", enlace)

  if enlaces and not faltantes:
      print("RESULTADO: todos los enlaces comprobados son correctos.")
  PY
  '''

- **Dónde lo usé (parte, script o pregunta):** Parte J.2. Incorporación y comprobación estructural de 'docs/bitacora/lab6-respuestas.md'.

- **Propósito (para qué lo necesitaba):** Comprobar la ubicación correcta del documento, verificar que estaban presentes todas las preguntas y comprobar la existencia de los archivos de evidencia enlazados.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** El comando cp permite incorporar el archivo al repositorio. Mediante ls, wc y head se comprueba su existencia, tamaño, número de líneas y contenido inicial. Los comandos grep permiten localizar y contabilizar los encabezados de las preguntas mediante expresiones regulares. La primera búsqueda de las preguntas intercaladas devolvió cero debido a que sus encabezados utilizaban un punto medio en lugar de un punto convencional, por lo que se realizó una búsqueda más flexible. El código Python extrae las referencias a las evidencias, elimina las duplicidades para comprobar los archivos y verifica su existencia mediante las rutas relativas.

  Los resultados obtenidos fueron:

  | Comprobación | Resultado |
  | :--- | ---: |
  | Tamaño del documento | 38 KB |
  | Número de líneas | 643 |
  | Preguntas de comprobación | 20 |
  | Preguntas intercaladas | 9 |
  | Preguntas del simulacro | 22 |
  | Total de preguntas | 51 |
  | Referencias a evidencias | 78 |
  | Archivos de evidencia distintos | 35 |
  | Archivos inexistentes | 0 |

- **Evidencia de ejecución (archivo de docs/bitacora/lab6/evidencia con mi cabecera):** Salidas de terminal correspondientes a las comprobaciones del documento, las 51 preguntas y los 78 enlaces. Estas comprobaciones se realizaron directamente desde Bash, sin generar un archivo de evidencia independiente ni modificar la base de datos.
