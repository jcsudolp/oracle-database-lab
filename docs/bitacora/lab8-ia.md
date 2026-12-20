He leído la política de uso de IA de la asignatura.

# Declaración de uso de IA · Lab 8 · E021

## Entrada 1 · Copia del kit en Ubuntu

- **Herramienta:** ChatGPT
- **Prompt (literal, copiado tal cual):**
```text
Al igual que anteriores veces, necesito que me hagas el paso a paso y que primero me ayudes a meter el repo-kit del escritorio a Ubuntu. Gracias.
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

- **Dónde lo usé (parte, script o pregunta):** Parte A.1, al pasar el kit del escritorio de Windows al repositorio de Ubuntu.
- **Propósito (para qué lo necesitaba):** Quería ver qué archivos iba a cambiar antes de copiar nada y conservar mi configuración de los laboratorios anteriores.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Guardé la ruta del kit en `KIT`. Con `-n` pude ver qué se copiaría. Después repetí la orden sin esa opción para hacer la copia. Excluí `.env` y `.git` para conservar mi configuración y el historial del repositorio. Comparé el resultado de `sha256sum` antes y después y coincidía.
- **Evidencia de ejecución (archivo de docs/bitacora/lab8/evidencia con mi cabecera):** Lo ejecuté en Ubuntu (WSL). Las salidas de la terminal que adjunté al chat están en `Texto pegado(20261219-170257).txt` y `Texto pegado(20261219-170356).txt`. Son registros locales sin cabecera de Oracle. `docs/bitacora/lab8/evidencia/casos/20261219T170601Z_00_preparar.txt` corresponde a la preparación posterior de U8.

## Entrada 2 · Lectura del árbol de bloqueos

- **Herramienta:** ChatGPT
- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (conc/8-concurrencia)
$ t8 bloqueos

== Árbol de bloqueos (raíz = bloqueador; debajo, quien le espera)

ARBOL                  USUARIO  MODULO     ACCION          STATUS    SEG_ESTADO EVENTO                         OBJETO
---------------------- -------- ---------- --------------- --------- ---------- ------------------------------ ------------
219,3137               U8       L8-C01     pantalla-ana    INACTIVE          26 SQL*Net message from client
  46,58792             U8       L8-C01     transferencia-3 ACTIVE            21 enq: TX - row lock contention  CUENTA
  65,24857             U8       L8-C01     transferencia-2 ACTIVE            22 enq: TX - row lock contention  CUENTA
  208,10486            U8       L8-C01     transferencia-1 ACTIVE            23 enq: TX - row lock contention  CUENTA

== Bloqueadores raíz y la orden para terminarlos (compruébalo antes: su transacción se DESHARÁ)

ORDEN                                                      LE_ESPERAN
---------------------------------------------------------- ----------
ALTER SYSTEM KILL SESSION '219,3137' IMMEDIATE;                     3
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** no aplica
- **Dónde lo usé (parte, script o pregunta):** Parte B, C01. Interpretación de la salida de `t8 bloqueos`.
- **Propósito (para qué lo necesitaba):** Quería entender cómo podía estar inactiva la sesión de Ana y tener tres transferencias esperando.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Le pasé el árbol de bloqueos. Me ayudó a distinguir el estado de la sesión del estado de su transacción. Ana había dejado un cambio sin confirmar. Cuando miré el árbol llevaba 26 segundos inactiva y, al guardar el diagnóstico, ya llevaba 172.
- **Evidencia de ejecución (archivo de docs/bitacora/lab8/evidencia con mi cabecera):** no aplica

## Entrada 3 · Tutoría de los casos de concurrencia

- **Herramienta:** ChatGPT
- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (conc/8-concurrencia)
$ caso8 C01 provocar
== Caso C01 ★ · La transferencia de Ana no termina: una sesión abandonada bloquea la cuenta
>> 8.3/C01_sesion-bloqueadora/provocar.sh  ->  salidas/C01_provocar.txt

==================== C01 · provocar · una sesión abandonada con una fila bloqueada y tres que esperan ====================
  2.2       -- S1 (pantalla de Ana): UPDATE de la cuenta 1 sin COMMIT; el usuario se va a comer
  5.3       -- S2 (transferencia 1): UPDATE de la misma cuenta 1, con COMMIT
  6.4       -- S3 (transferencia 2): UPDATE de la misma cuenta 1, con COMMIT
  7.5       -- S4 (transferencia 3): UPDATE de la misma cuenta 1, con COMMIT
 10.7       -- Estado: 3 sesiones esperando un bloqueo de fila (enq: TX)
 10.7       -- Siguiente fase: caso8 C01 entender
   evidencia: docs/bitacora/lab8/evidencia/casos/20261219T175430Z_C01_provocar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** no aplica
- **Dónde lo usé (parte, script o pregunta):** Parte B, seguimiento de C13, C01, C02, C03, C04, C09 y C14.
- **Propósito (para qué lo necesitaba):** Encontrar la explicación sobre por qué unas operaciones esperaban, otras fallaban y algunas terminaban sin error aunque el resultado fuera incorrecto para poder reflexionar y aprendersobre ello.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Fui pasando las salidas de los casos y las comenté con ChatGPT. En C02 me sirvió para leer las dos filas del grafo y en C04 para entender por qué tres ingresos podían dejar el saldo en 1100 €. Los procedimientos que usé en esas pruebas venían en el kit de la asignatura.
- **Evidencia de ejecución (archivo de docs/bitacora/lab8/evidencia con mi cabecera):** no aplica

## Entrada 4 · Los tres mensajes del registro de alertas

- **Herramienta:** ChatGPT
- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (conc/8-concurrencia)
$ caso8 C04 diagnosticar
== Caso C04 ★ · Tres ingresos de 100 y el saldo solo sube 100 (actualización perdida)
>> 8.3/C04_actualizacion-perdida/diagnosticar.sql  ->  salidas/C04_diagnosticar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET LINESIZE 130
SYS@FREE> COLUMN text FORMAT A100
SYS@FREE> COLUMN cambiado FORMAT A23
SYS@FREE> -- 1) ninguna espera por bloqueo ni ningún error registrado: las vistas de diagnóstico no lo ven
SYS@FREE> SELECT COUNT(*) AS esperando_tx FROM v$session WHERE username = 'U8' AND event LIKE 'enq: TX%';

ESPERANDO_TX
------------
           0

1 row selected.

SYS@FREE> SELECT COUNT(*) AS errores_alert_10min FROM v$diag_alert_ext
  2  WHERE  originating_timestamp > SYSTIMESTAMP - INTERVAL '10' MINUTE AND message_text LIKE '%ORA-%';

ERRORES_ALERT_10MIN
-------------------
                  3

1 row selected.

SYS@FREE> -- 2) el patrón: leer (SELECT sin FOR UPDATE), calcular fuera y escribir un valor ABSOLUTO
SYS@FREE> SELECT line, RTRIM(text, CHR(10)) AS text FROM dba_source WHERE owner = 'U8' AND name = 'L8_INGRESAR' ORDER BY line;

      LINE TEXT
---------- ----------------------------------------------------------------------------------------------------
         1 PROCEDURE    l8_ingresar (p_cuenta NUMBER, p_importe NUMBER) AS
         2   v_saldo NUMBER;
         3 BEGIN
         4   SELECT saldo INTO v_saldo FROM u8.cuenta WHERE id_cuenta = p_cuenta; -- 1) leer
         5   DBMS_SESSION.SLEEP(1); -- 2) antifraude
         6   UPDATE u8.cuenta SET saldo = v_saldo + p_importe WHERE id_cuenta = p_cuenta; -- 3) escribir
         7   COMMIT;
         8 END;

8 rows selected.

SYS@FREE> -- 3) ORA_ROWSCN: el último cambio confirmado de la fila (el ingreso que «ganó»)
SYS@FREE> SELECT id_cuenta, saldo, ORA_ROWSCN, SCN_TO_TIMESTAMP(ORA_ROWSCN) AS cambiado FROM u8.cuenta WHERE id_cuenta = 400;

 ID_CUENTA      SALDO ORA_ROWSCN CAMBIADO
---------- ---------- ---------- -----------------------
       400       1100    5004371 2026-12-19 18:30:10.000

1 row selected.

SYS@FREE> Disconnected from Oracle AI Database 26ai Free Release 23.26.3.0.0 - Develop, Learn, and Run for Free
   evidencia: docs/bitacora/lab8/evidencia/casos/20261219T183132Z_C04_diagnosticar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```sql
SELECT TO_CHAR(
           SYS_EXTRACT_UTC(originating_timestamp),
           'YYYY-MM-DD HH24:MI:SS'
       ) AS fecha,
       message_text AS mensaje
FROM v$diag_alert_ext
WHERE SYS_EXTRACT_UTC(originating_timestamp)
      BETWEEN TIMESTAMP '2026-12-19 18:21:32'
          AND TIMESTAMP '2026-12-19 18:31:32'
AND message_text LIKE '%ORA-%'
ORDER BY originating_timestamp;
```

- **Dónde lo usé (parte, script o pregunta):** Parte B, C04. Consulta adicional en SQL*Plus, dentro de `FREEPDB1`.
- **Propósito (para qué lo necesitaba):** El diagnóstico contaba tres mensajes con «ORA-» y quería comprobar si tenían relación con los ingresos.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** El SELECT muestra la hora en UTC y el texto de cada aviso. FROM consulta el registro de alertas. Con BETWEEN acoté los diez minutos que había revisado el diagnóstico y con LIKE busqué «ORA-». ORDER BY los ordena por fecha. Los tres eran cierres de sesiones de C03 y C03V con resultado ORA-00000.
- **Evidencia de ejecución (archivo de docs/bitacora/lab8/evidencia con mi cabecera):** `docs/bitacora/lab8/evidencia/casos/20261219T183132Z_C04_diagnosticar.txt` recoge el recuento de tres. Ejecuté la consulta de detalle en SQL*Plus a las 18:33 y pegué la salida en el chat. No he localizado un archivo con cabecera que recoja esa segunda consulta.

## Entrada 5 · Comprobación de las fases y las cabeceras

- **Herramienta:** ChatGPT
- **Prompt (literal, copiado tal cual):**
```text
¿Cómo tendría que seguir?.
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
for caso in C05 C06 C12 C15
do
    echo "===== $caso ====="
    for fase in provocar entender diagnosticar solucionar validar observar
    do
        cantidad=$(find docs/bitacora/lab8/evidencia/casos/ \
          -type f -name "*_${caso}_${fase}.txt" | wc -l)

        if [ "$cantidad" -eq 1 ]
        then
            echo "OK - $fase"
        else
            echo "REVISAR - $fase ($cantidad archivos)"
        fi
    done
done

for archivo in docs/bitacora/lab8/evidencia/casos/*_C{05,06,12,15}_*.txt
do
    if ! head -n 1 "$archivo" | grep -q '^== EVIDENCIA alumno=E021 '
    then
        echo "REVISAR - $archivo"
    fi
done

grep -H 'FALLO' \
  docs/bitacora/lab8/evidencia/casos/*_C{05,06,12,15}_validar.txt
grep -Hc '^OK' \
  docs/bitacora/lab8/evidencia/casos/*_C{05,06,12,15}_validar.txt
```

- **Dónde lo usé (parte, script o pregunta):** Parte C, una vez terminados los casos C05, C06, C12 y C15 y antes de realizar el commit.
- **Propósito (para qué lo necesitaba):** Asegurarme de que había realizado todas las fases de cada caso y de que los archivos de evidencia se habían generado correctamente.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Recorre los cuatro casos y comprueba que exista un único archivo por cada una de las seis fases. Después revisa que cada archivo tenga  el "E021" en la primera línea y busca posibles fallos en las validaciones. De esta manera pude comprobar los 24 archivos sin tener que abrirlos individualmente.
- **Evidencia de ejecución (archivo de docs/bitacora/lab8/evidencia con mi cabecera):** Comprobación realizada desde la terminal de Ubuntu sobre los 24 archivos de la parte C situados en `docs/bitacora/lab8/evidencia/casos/`. La salida se consultó directamente en la terminal y no se guardó en un archivo independiente.

## Entrada 6 · Tutoría sobre undo y recuperación

- **Herramienta:** ChatGPT
- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (conc/8-concurrencia)
$ caso8 C06 validar
== Caso C06 ★ · La carga masiva falla con ORA-30036 (sin espacio de undo)
>> 8.5/C06_ora30036/validar.sh  ->  salidas/C06_validar.txt

==================== C06 · validar · la carga masiva otra vez ====================
  0.7  APP | 200000 rows updated.
  0.7  APP |       5651       44.1
OK    la carga de 200000 filas cabe en el undo
   undo usado por la carga: 44.1 MB
OK    el undo de la PDB puede crecer (AUTOEXTENSIBLE) (1)
   evidencia: docs/bitacora/lab8/evidencia/casos/20261219T191812Z_C06_validar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** no aplica
- **Dónde lo usé (parte, script o pregunta):** Parte C, casos C05, C06, C12 y C15.
- **Propósito (para qué lo necesitaba):** Quería distinguir qué le faltaba a Oracle en cada error y entender qué datos se conservaban después de apagar la instancia.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Con las salidas del kit repasé por qué en C05 fallaba el informe y en C06 fallaba la carga. En la validación de C06 vi que la carga había usado 44,1 MB de undo. También comparé los saldos de C12 después del arranque y el recuento de movimientos de C15 antes y después del borrado. Para esta parte de la tutoría usé los scripts facilitados.
- **Evidencia de ejecución (archivo de docs/bitacora/lab8/evidencia con mi cabecera):** no aplica

## Entrada 7 · Asignación de los incidentes

- **Herramienta:** ChatGPT
- **Prompt (literal, copiado tal cual):**
```text
¿Porqué sabes que este es el que se me ha asignado?
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** no aplica
- **Dónde lo usé (parte, script o pregunta):** Parte D, elección de los dos incidentes.
- **Propósito (para qué lo necesitaba):** Quería asegurarme de que estaba resolviendo los incidentes que correspondían a mi código.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** ChatGPT había sugerido C07. Consulté la asignación del kit con `incidente8 --mios` y comprobé que a mi (E021) me correspondían INC-803 e INC-804. Dejé C07 para la reflexión opcional.
- **Evidencia de ejecución (archivo de docs/bitacora/lab8/evidencia con mi cabecera):** no aplica

## Entrada 8 · INC-803 · Localizar la espera

- **Herramienta:** ChatGPT
- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (conc/8-concurrencia)
$ t8 locks MOVIMIENTO

       SID USERNAME   MODULE   TYPE OBJETO           LMODE    REQUEST       BLOCK        SEG
---------- ---------- -------- ---- ---------------- -------- -------- ---------- ----------
        65 U8         INC-803  TX                    X(6)     -                 1        204
        65 U8         INC-803  TM   CUENTA           RX(3)    -                 0        204
        65 U8         INC-803  TM   MOVIMIENTO       RX(3)    -                 0        204
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (conc/8-concurrencia)
$ t8 locks

       SID USERNAME   MODULE   TYPE OBJETO           LMODE    REQUEST       BLOCK        SEG
---------- ---------- -------- ---- ---------------- -------- -------- ---------- ----------
        65 U8         INC-803  TX                    X(6)     -                 1        208
        65 U8         INC-803  TM   CUENTA           RX(3)    -                 0        208
        65 U8         INC-803  TM   MOVIMIENTO       RX(3)    -                 0        208
       175 U8         INC-803  TX                    -        S(4)              0        206
       175 U8         INC-803  TX                    X(6)     -                 0        206
       175 U8         INC-803  TM   CLIENTE          RS(2)    -                 0        206
       175 U8         INC-803  TM   CUENTA           RX(3)    -                 0        206
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (conc/8-concurrencia)
$ t8 fk U8

TABLA            RESTRICCION      COLUMNA        PROPUESTA
---------------- ---------------- -------------- --------------------------------------------------------------------------------
CUENTA           SYS_C009167      ID_CLIENTE     CREATE INDEX u8.ix_cuenta_id_cliente ON u8.cuenta (id_cliente) ONLINE;
MOVIMIENTO       FK_MOV_CUENTA    ID_CUENTA      CREATE INDEX u8.ix_movimiento_id_cuenta ON u8.movimiento (id_cuenta) ONLINE;
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (conc/8-concurrencia)
$ t8 transacciones

       SID    SERIAL# USERNAME   MODULE   STATUS    START_TIME            USED_UBLK  USED_UREC    UNDO_MB
---------- ---------- ---------- -------- --------- -------------------- ---------- ---------- ----------
        65      49739 U8         INC-803  INACTIVE  12/19/26 19:38:32             1          2          0
       175      51908 U8         INC-803  ACTIVE    12/19/26 19:38:34             1          2          0
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```sql
SELECT s.sid,
       s.serial#,
       s.action,
       s.status,
       s.event,
       s.blocking_session AS bloqueador,
       s.row_wait_obj#,
       o.object_name AS objeto
FROM v$session s
LEFT JOIN dba_objects o
       ON o.object_id = s.row_wait_obj#
WHERE s.module = 'INC-803'
ORDER BY s.sid;
```

- **Dónde lo usé (parte, script o pregunta):** Parte D, primer incidente. Diagnóstico de la baja de la cuenta 10121.
- **Propósito (para qué lo necesitaba):** Me extrañaba que el cobro de la cafetería afectara a la baja de otra cuenta. Quería saber en qué tabla se producía la espera.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** El SELECT muestra los identificadores de sesión, la acción, el estado, el evento y el bloqueador. En V$SESSION obtuve el número del objeto y con LEFT JOIN busqué su nombre en DBA_OBJECTS. WHERE limita la consulta al incidente y ORDER BY ordena por sesión. La 175 esperaba a la 65 en el objeto 75173, MOVIMIENTO.
- **Evidencia de ejecución (archivo de docs/bitacora/lab8/evidencia con mi cabecera):** `docs/bitacora/lab8/evidencia/incidentes/20261219T193845Z_INC-803_verificar.txt` acredita la espera y la falta del índice. Los identificadores y el objeto los vi en SQL*Plus a las 19:43. No he localizado un spool de esa consulta con cabecera.

## Entrada 9 · INC-803 · Comprobar la baja y crear el índice

- **Herramienta:** ChatGPT
- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (conc/8-concurrencia)
$ docker exec -it oralab-26ai sqlplus / as sysdba

SQL*Plus: Release 23.26.3.0.0 - Production on Sat Dec 19 19:43:30 2026
Version 23.26.3.0.0

Copyright (c) 1982, 2026, Oracle.  All rights reserved.


Connected to:
Oracle AI Database 26ai Free Release 23.26.3.0.0 - Develop, Learn, and Run for Free
Version 23.26.3.0.0

19:43:30 E021 SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

19:43:34 E021 SYS@FREE> SHOW CON_NAME;

CON_NAME
------------------------------
FREEPDB1
19:43:37 E021 SYS@FREE> SET LINESIZE 200
SET PAGESIZE 100
COLUMN action FORMAT A15
COLUMN event FORMAT A35
COLUMN objeto FORMAT A1519:43:42 E021 SYS@FREE> 19:43:42 E021 SYS@FREE> 19:43:42 E021 SYS@FREE> 19:43:42 E021 SYS@FREE>
19:43:43 E021 SYS@FREE> SELECT s.sid,
       s.serial#,
       s.action,
       s.status,
       s.event,
       s.blocking_session AS bloqueador,
       s.row_wait_obj#,
       o.object_name AS objeto
FROM v$session s
LEFT JOIN dba_objects o
       ON o.object_id = s.row_wait_obj#
WHERE s.module = 'INC-803'
ORDER BY s.sid;19:43:48   2  19:43:48   3  19:43:48   4  19:43:48   5  19:43:48   6  19:43:48   7  19:43:48   8  19:43:48   9  19:43:48  10  19:43:48  11  19:43:48  12  19:43:48  13

       SID    SERIAL# ACTION          STATUS   EVENT                               BLOQUEADOR ROW_WAIT_OBJ# OBJETO
---------- ---------- --------------- -------- ----------------------------------- ---------- ------------- ---------------
        65      49739 cafeteria       INACTIVE SQL*Net message from client                            -1
       175      51908 bajas           ACTIVE   enq: TX - row lock contention               65         75173 MOVIMIENTO
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
t8 bloqueos
t8 matar 65
t8 bloqueos
t8 transacciones
```

```sql
SELECT COUNT(*) AS cuenta_10121
FROM u8.cuenta
WHERE id_cuenta = 10121;

CREATE INDEX u8.ix_movimiento_id_cuenta
ON u8.movimiento (id_cuenta) ONLINE;
```

- **Dónde lo usé (parte, script o pregunta):** Parte D, primer incidente. Orden de las actuaciones y comprobación de la baja.
- **Propósito (para qué lo necesitaba):** Necesitaba decidir cuándo crear el índice y saber si tenía que repetir la baja.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Tras comprobar de nuevo el bloqueador, usé la herramienta del kit para terminar la sesión 65. Se deshizo el cobro pendiente. COUNT(*) cuenta las filas de CUENTA que cumplen el filtro del WHERE. Para la 10121 devolvió 0, así que la baja ya había terminado. Después creé el índice que proponía `t8 fk U8`. La ayuda consistió en ordenar los pasos y comprobar el resultado.
- **Evidencia de ejecución (archivo de docs/bitacora/lab8/evidencia con mi cabecera):** `docs/bitacora/lab8/evidencia/incidentes/20261219T194835Z_INC-803_verificar.txt` confirma el índice, cero esperas y la baja de la cuenta. Las órdenes manuales se ven en la terminal que compartí en el chat.

## Entrada 10 · INC-804 · Espacio y retención del undo

- **Herramienta:** ChatGPT
- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (conc/8-concurrencia)
$ t8 alert 30 ORA-01555

HORA     MESSAGE_TEXT
-------- ------------------------------------------------------------------------------------------------------------------------
19:53:20 Errors in file /opt/oracle/diag/rdbms/free/FREE/trace/FREE_ora_15563.trc:
         ORA-01555: snapshot too old: rollback segment number 20 with name "_SYSSMU20_2665637710$" too small

juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (conc/8-concurrencia)
$ t8 undo

NAME                         VALUE
---------------------------- --------------------
temp_undo_enabled            FALSE
undo_retention               300
undo_tablespace              UNDO_L8

TABLESPACE_N         MB AUT     MAX_MB RETENTION
------------ ---------- --- ---------- -----------
UNDOTBS1            220 YES   33554432 NOGUARANTEE
UNDO_L8              10 NO           0 NOGUARANTEE

TABLESPACE_N STATUS            MB
------------ --------- ----------
UNDOTBS1     EXPIRED         41.3
UNDOTBS1     UNEXPIRED         10
UNDO_L8      UNEXPIRED          9

DESDE HASTA   UNDOBLKS   TXNCOUNT MAXQUERYLEN RETENCION_AJUSTADA  ORA_01555  ORA_30036
----- ----- ---------- ---------- ----------- ------------------ ---------- ----------
19:44 19:54       6216        311         767                 82          1          0
19:34 19:44          9        339           0                900          0          0
19:24 19:34         82        419           0                900          0          0
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (conc/8-concurrencia)
$ cat scripts/t8/8.5/C05_ora01555/solucionar.sh
#!/usr/bin/env bash
# C05 · fase 4 · solucionar: espacio para que el undo confirmado sobreviva lo que dura el informe más largo
#   (autoextensión) y una retención mayor que esa duración. Con autoextensión, Oracle ajusta la retención
#   (TUNED_UNDORETENTION) a la consulta más larga. Lo que NO se hace: bajar la retención ni confirmar más a menudo.
source "$(dirname "$0")/../../_comun.sh"
titulo "C05 · solucionar · espacio y retención para el undo"
sesion DBA "/ as sysdba" <<'SQL'
DECLARE v VARCHAR2(400);
BEGIN
  FOR f IN (SELECT file_name FROM dba_data_files WHERE tablespace_name = 'UNDO_L8') LOOP
    v := 'ALTER DATABASE DATAFILE ''' || f.file_name || ''' RESIZE 200M';
    EXECUTE IMMEDIATE v; DBMS_OUTPUT.PUT_LINE(v);
    v := 'ALTER DATABASE DATAFILE ''' || f.file_name || ''' AUTOEXTEND ON NEXT 50M MAXSIZE 2G';
    EXECUTE IMMEDIATE v; DBMS_OUTPUT.PUT_LINE(v);
  END LOOP;
END;
/
ALTER SYSTEM SET undo_retention = 1800;
SELECT tablespace_name, ROUND(bytes / 1048576) AS mb, autoextensible FROM dba_data_files WHERE tablespace_name = 'UNDO_L8';
SELECT name, value FROM v$parameter WHERE name = 'undo_retention';
SQL
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```sql
DECLARE
    v VARCHAR2(400);
BEGIN
    FOR f IN (
        SELECT file_name
        FROM dba_data_files
        WHERE tablespace_name = 'UNDO_L8'
    ) LOOP

        v := 'ALTER DATABASE DATAFILE '''
             || f.file_name || ''' RESIZE 200M';

        EXECUTE IMMEDIATE v;
        DBMS_OUTPUT.PUT_LINE(v);

        v := 'ALTER DATABASE DATAFILE '''
             || f.file_name ||
             ''' AUTOEXTEND ON NEXT 50M MAXSIZE 2G';

        EXECUTE IMMEDIATE v;
        DBMS_OUTPUT.PUT_LINE(v);

    END LOOP;
END;
/
ALTER SYSTEM SET undo_retention = 1800;

SELECT tablespace_name,
       ROUND(bytes / 1048576) AS mb,
       autoextensible,
       ROUND(maxbytes / 1048576) AS max_mb
FROM dba_data_files
WHERE tablespace_name = 'UNDO_L8';

SELECT name, value
FROM v$parameter
WHERE name IN ('undo_retention', 'undo_tablespace')
ORDER BY name;

SELECT d.tablespace_name,
       d.increment_by AS bloques,
       t.block_size AS bytes_bloque,
       ROUND(d.increment_by * t.block_size / 1048576, 2)
       AS incremento_mb
FROM dba_data_files d
JOIN dba_tablespaces t
ON d.tablespace_name = t.tablespace_name
WHERE d.tablespace_name = 'UNDO_L8';
```

- **Dónde lo usé (parte, script o pregunta):** Parte D, segundo incidente, en `FREEPDB1`. Partí de `scripts/t8/8.5/C05_ora01555/solucionar.sh`.
- **Propósito (para qué lo necesitaba):** Quería adaptar el ejemplo de C05 al informe de 21 minutos y comprobar en mi base el tamaño, el crecimiento y la retención.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** El bucle busca la ruta del fichero de UNDO_L8. En la variable v prepara cada orden, EXECUTE IMMEDIATE la ejecuta y DBMS_OUTPUT muestra lo ejecutado. Amplié el fichero a 200 MB y permití que creciera de 50 en 50 MB hasta 2 GB. Fijé la retención en 1800 segundos porque 21 minutos son 1260 segundos. Las dos primeras consultas comprueban el fichero y los parámetros. La última une los datos del fichero con los del tablespace. Multipliqué 6400 bloques por 8192 bytes y dividí entre 1048576 para comprobar que el incremento era de 50 MB.
- **Evidencia de ejecución (archivo de docs/bitacora/lab8/evidencia con mi cabecera):** `docs/bitacora/lab8/evidencia/incidentes/20261219T195320Z_INC-804_verificar.txt` recoge el fallo inicial. `docs/bitacora/lab8/evidencia/incidentes/20261219T195727Z_INC-804_verificar.txt` confirma la lectura de 200000 filas, la retención y la autoextensión. La ruta del fichero, el tamaño y el incremento aparecen en mi sesión manual de SQL*Plus de las 19:55 a las 19:56.

## Entrada 11 · Comprobación del Markdown en Ubuntu

- **Herramienta:** ChatGPT
- **Prompt (literal, copiado tal cual):**
```text
¿Puedes comprobar si lo he redactado según el estándar y todo es correcto?
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**
```bash
sed -i -E 's/  +$/\\/; s/[[:blank:]]+$//' \
  docs/bitacora/lab8-respuestas.md
sed -i '332s|, docs/bitacora/|, `docs/bitacora/|' \
  docs/bitacora/lab8-respuestas.md

awk '{
    n=gsub(/\x60/,"&")
    if (n%2 != 0 && $0 !~ /^[[:space:]]*\x60\x60\x60/)
        print NR, $0
}' docs/bitacora/lab8-respuestas.md

grep -oE 'docs/bitacora/lab8/evidencia/[[:alnum:]_./-]+\.txt' \
  docs/bitacora/lab8-respuestas.md |
  sort -u |
  while IFS= read -r archivo
  do
      if [ ! -f "$archivo" ]
      then
          echo "FALTA - $archivo"
      fi
  done

R="docs/bitacora/lab8-respuestas.md"
for t in C01 C02 C03 C04 C09 C13 C14 C05 C06 C12 C15 \
  "Incidente 1" "Incidente 2" "Reflexión"
do
    if grep -aq "^## .*$t" "$R"
    then
        echo "OK - $t"
    else
        echo "FALTA - $t"
    fi
done
```

- **Dónde lo usé (parte, script o pregunta):** Parte E. Revisión de `docs/bitacora/lab8-respuestas.md` en la rama `conc/8-concurrencia`.
- **Propósito (para qué lo necesitaba):** Quería detectar errores de formato, comprobar las rutas y asegurarme de que había copiado la versión que acababa de guardar.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Con sed quité los espacios finales y corregí una comilla invertida en la reflexión. Con awk busqué líneas con comillas sin pareja. Con grep extraje las rutas y con sort eliminé las repetidas. Comprobé los 14 apartados y encontré 69 rutas distintas. Después de la última copia, cmp confirmó que los dos archivos eran idénticos y git diff --check no mostró avisos.
- **Evidencia de ejecución (archivo de docs/bitacora/lab8/evidencia con mi cabecera):** La salida de las comprobaciones está en mi terminal de Ubuntu y en la conversación. La revisión de 69 rutas corresponde a la copia anterior a las últimas correcciones. No tengo un spool de Oracle de estas órdenes de Bash.