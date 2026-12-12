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

## Entrada 3

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C03 solucionar
== Caso C03 ★ · La web concatena literales: tormenta de análisis completos (hard parse)
>> 6.2/C03_literales-hard-parse/solucionar.sql  ->  salidas/C03_solucionar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF

System altered.

== 5 000 fichas con la versión corregida (variable de enlace) ... ==

PL/SQL procedure successfully completed.

MODO       LLAMADAS   MS_TOTAL HARD_PARSES MS_POR_FICHA
-------- ---------- ---------- ----------- ------------
LITERAL        5000       1920        5053         .384
BIND           5000        100          28          .02

2 rows selected.

   evidencia: docs/bitacora/lab7/evidencia/casos/20261212T164916Z_C03_solucionar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**
No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):**
Parte C del Laboratorio 7. Caso C03.

- **Propósito (para qué lo necesitaba):**
Comprender y cuantificar la mejora obtenida mediante la utilización de variables de enlace.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Para poder entender cómo la utilización de variables de enlace facilita la reutilización de las sentencias SQL. Comparando mis resultados, he comprobado que se reduce considerablemente el número de análisis completos y el tiempo necesario para ejecutar las mismas 5.000 consultas.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
No aplica (consulta pedagógica).

## Entrada 4

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C03 validar
== Caso C03 ★ · La web concatena literales: tormenta de análisis completos (hard parse)
>> 6.2/C03_literales-hard-parse/validar.sql  ->  salidas/C03_validar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF FEEDBACK OFF

RESULTADO
--------------------------------------------------------------------------------------------------------------
OK    Hard parses: 28 con variables de enlace frente a 5053 con literales
OK    Tiempo total: 100 ms frente a 1920 ms
OK    Cursores en la shared pool: 1 con variables, 772 con literales (y los que ya expulsó)
   evidencia: docs/bitacora/lab7/evidencia/casos/20261212T165010Z_C03_validar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte C del Laboratorio 7. Caso C03.

- **Propósito (para qué lo necesitaba):** Comprender los resultados de la validación y las diferencias entre las variables de enlace y CURSOR_SHARING = FORCE.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Poder interpretar la reducción del número de cursores, los análisis completos y el tiempo de ejecución. También he comprendido que el DBA puede utilizar CURSOR_SHARING = FORCE como medida temporal cuando no es posible modificar inmediatamente el código de la aplicación.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):** No aplica (consulta pedagógica).

## Entrada 5

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C03 observar
== Caso C03 ★ · La web concatena literales: tormenta de análisis completos (hard parse)
>> 6.2/C03_literales-hard-parse/observar.sql  ->  salidas/C03_observar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF

System altered.

Session altered.

== La versión de LITERALES otra vez, ahora con CURSOR_SHARING = FORCE en la sesión ... ==

PL/SQL procedure successfully completed.

Session altered.

MODO       LLAMADAS   MS_TOTAL HARD_PARSES MS_POR_FICHA
-------- ---------- ---------- ----------- ------------
LITERAL        5000       1920        5053         .384
FORCE          5000        140          31         .028
BIND           5000        100          28          .02

3 rows selected.

== El texto que ha guardado Oracle: el literal se ha convertido en una variable del sistema ==

SQL_ID        EXECUTIONS SQL_TEXT
------------- ---------- ------------------------------------------------------------------------------------------
bba34k3qhx6j7       5000 SELECT /* t6_ficha */ nombre, ciudad FROM t6.cliente WHERE id_cliente = :"SYS_B_0"

1 row selected.

== Lo que debes retener ==
1. Síntoma de literales: CPU y «hard parse elapsed time» altos, miles de SQL_ID con 1 ejecución y la misma FIRMA.
2. La cura está en la aplicación: variables de enlace. Menos CPU, menos latches y una shared pool estable.
3. CURSOR_SHARING = FORCE es un parche (se pone por sesión, servicio o PDB): alivia, pero cambia todos los literales
(también los que dan selectividad al optimizador) y oculta el defecto. Se documenta y se retira cuando llega la cura.
   evidencia: docs/bitacora/lab7/evidencia/casos/20261212T165402Z_C03_observar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte C del Laboratorio 7. Caso C03.

- **Propósito (para qué lo necesitaba):** Comprender las diferencias de rendimiento entre los literales, las variables de enlace y CURSOR_SHARING = FORCE, así como las limitaciones de esta última estrategia.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Enseña a comprender cómo Oracle puede sustituir automáticamente los literales por variables del sistema mediante CURSOR_SHARING = FORCE. Se han podido comparar los tiempos y los análisis completos de las tres estrategias, comprendiendo por qué FORCE puede utilizarse temporalmente, pero es preferible corregir el código de la aplicación mediante variables de enlace.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):** No aplica (consulta pedagógica).

## Entrada 6

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C04 entender
== Caso C04 ★ · El informe mensual se desborda a TEMP (ordenar sin memoria)
>> 6.2/C04_informe-temp/entender.sql  ->  salidas/C04_entender.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF
== Lo que costó el informe ==

MODO                FILAS         MS TEMP_ESCRITOS MB_TEMP
-------------- ---------- ---------- ------------- -------
LEGADO            1000000       1510          5456    42.6

1 row selected.

-- Lectura: escribió en TEMP (disco) para ORDENAR. Una ordenación es bloqueante: hasta tener la última fila
-- no puede devolver la primera. Si no cabe en memoria, va a disco y vuelve a leerla.
   evidencia: docs/bitacora/lab7/evidencia/casos/20261212T165858Z_C04_entender.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte C del Laboratorio 7. Caso C04.

- **Propósito (para qué lo necesitaba):** Comprender el funcionamiento de las ordenaciones, las áreas de trabajo y el consumo de espacio TEMP.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Poder comprender por qué una ordenación que no dispone de suficiente memoria necesita escribir y leer datos en TEMP. También he aprendido a calcular el volumen de datos transferidos a partir del número de bloques y a distinguir una limitación de memoria de la sesión de una posible falta de memoria del servidor.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):** No aplica (consulta pedagógica).

## Entrada 7

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C04 diagnosticar
== Caso C04 ★ · El informe mensual se desborda a TEMP (ordenar sin memoria)
>> 6.2/C04_informe-temp/diagnosticar.sql  ->  salidas/C04_diagnosticar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF
== 1 · El área de trabajo de la ordenación: cuánta memoria necesitaba, cuánta usó y cómo se ejecutó ==

no rows selected

== 2 · ¿Por qué política MANUAL? Lo que se ejecuta al iniciar sesión la cuenta de informes ==

OWNER
---------------
TRIGGER_NAME
--------------------------------------------------------------------------------------------------------------------------------
TRIGGERING_EVENT
----------------------------------------------------------------------------------------------------------------------------------
STATUS
----------
T6
C04_LEGADO
LOGON
ENABLED

1 row selected.

TRIGGER_BODY
--------------------------------------------------------------------------------
BEGIN
  EXECUTE IMMEDIATE 'ALTER SESSION SET workarea_size_policy = MANUAL';
  EXECUTE IMMEDIATE 'ALTER SESSION SET sort_area_size = 1048576';
END;

1 row selected.

== 3 · Lo que la instancia asigna con la PGA automática (lo que el disparador anula) ==

NAME                         MB
-------------------- ----------
aggregate PGA target          0
 parameter

global memory bound         100

2 rows selected.

-- Lectura: OPTIMAL = en memoria; ONE PASS = una vuelta a TEMP; MULTI-PASS = varias (lo peor).
-- Con POLICY = MANUAL la sesión usa SORT_AREA_SIZE (1 MB) aunque la instancia tenga PGA de sobra.
   evidencia: docs/bitacora/lab7/evidencia/casos/20261212T170146Z_C04_diagnosticar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

```bash
cat scripts/t6/6.2/C04_informe-temp/diagnosticar.sql
```

- **Dónde lo usé (parte, script o pregunta):** Parte C del Laboratorio 7. Caso C04. Fase de diagnóstico.

- **Propósito (para qué lo necesitaba):** Comprender la causa del consumo de TEMP y la ausencia de resultados en la consulta del área de trabajo.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Muestra el poder comprender cómo el disparador heredado impone una política manual de gestión de memoria y restringe el área de ordenación a 1 MiB. También he aprendido que una consulta sobre una vista dinámica puede no devolver información sobre una operación ya ejecutada. Mediante el comando cat he podido inspeccionar el script original sin modificarlo.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):** docs/bitacora/lab7/evidencia/casos/20261212T170146Z_C04_diagnosticar.txt

## Entrada 8

- **Herramienta:** ChatGPT
- **Prompt (literal, copiado tal cual):**

Primer mensaje:
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ cat scripts/t6/6.2/C04_informe-temp/diagnosticar.sql
-- C04 · diagnosticar · ¿por qué no cupo en memoria? El área de trabajo (V$SQL_WORKAREA) y la configuración heredada
@@../../_formato
ALTER SESSION SET CONTAINER = FREEPDB1;
SET ECHO OFF
COLUMN etiqueta FORMAT A10
COLUMN trigger_body FORMAT A80
COLUMN mb_optimo FORMAT 9990.0
COLUMN mb_temp FORMAT 9990.0
PROMPT == 1 · El área de trabajo de la ordenación: cuánta memoria necesitaba, cuánta usó y cómo se ejecutó ==
SELECT REGEXP_SUBSTR(s.sql_text, 't6_informe_(\w+)', 1, 1, NULL, 1) AS etiqueta, w.operation_type,
       ROUND(w.estimated_optimal_size / 1048576, 1) AS mb_optimo, ROUND(w.last_memory_used / 1024) AS kb_usados,
       w.last_execution, ROUND(w.last_tempseg_size / 1048576, 1) AS mb_temp, w.policy
  FROM v$sql_workarea w JOIN v$sql s ON s.sql_id = w.sql_id AND s.child_number = w.child_number
 WHERE s.sql_text LIKE 'SELECT /*+ t6_informe%';
PROMPT == 2 · ¿Por qué política MANUAL? Lo que se ejecuta al iniciar sesión la cuenta de informes ==
SELECT owner, trigger_name, triggering_event, status FROM dba_triggers WHERE owner = 'T6' AND triggering_event LIKE 'LOGON%';
SET LONG 400
SELECT trigger_body FROM dba_triggers WHERE owner = 'T6' AND trigger_name = 'C04_LEGADO';
PROMPT == 3 · Lo que la instancia asigna con la PGA automática (lo que el disparador anula) ==
SELECT name, ROUND(value / 1048576) AS mb FROM v$pgastat WHERE name IN ('aggregate PGA target parameter', 'global memory bound');
PROMPT -- Lectura: OPTIMAL = en memoria; ONE PASS = una vuelta a TEMP; MULTI-PASS = varias (lo peor).
PROMPT -- Con POLICY = MANUAL la sesión usa SORT_AREA_SIZE (1 MB) aunque la instancia tenga PGA de sobra.
EXIT
```

Segundo mensaje:
```text
16:29:48 E021 SYS@FREE> SELECT sql_id,
       child_number,
       executions,
       SUBSTR(sql_text, 1, 150) AS texto
FROM v$sql
WHERE LOWER(sql_text) LIKE '%t6_informe%'
  AND command_type = 3;17:03:13   2  17:03:13   3  17:03:13   4  17:03:13   5  17:03:13   6  17:03:13   7

SQL_ID        CHILD_NUMBER EXECUTIONS
------------- ------------ ----------
TEXTO
--------------------------------------------------------------------------------
ajgq9yut2syn8            0          1
SELECT REGEXP_SUBSTR(s.sql_text, 't6_informe_(\w+)', 1, 1, NULL, 1) AS etiqueta,
 w.operation_type,        ROUND(w.estimated_optimal_size / 1048576, 1)

c6xnyn11udnbm            0          1
SELECT sql_id,        child_number,        executions,        SUBSTR(sql_text, 1
, 150) AS texto FROM v$sql WHERE LOWER(sql_text) LIKE '%t6_informe%'
```

Tercer mensaje:
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ cat scripts/t6/6.2/C04_informe-temp/provocar.sql
-- C04 · provocar · el «ranking de pedidos por importe» de la herramienta de informes (cuenta T6_INF)
-- La cuenta de informes arrastra un disparador de inicio de sesión de una versión antigua de la herramienta (de cuando
-- no existía la PGA automática): pone WORKAREA_SIZE_POLICY = MANUAL y SORT_AREA_SIZE = 1 MB en cada sesión.
-- Efectos: cuenta T6_INF, disparador T6.C04_LEGADO, tabla T6.C04_MEDIDA. Errores esperados: ninguno
@@../../_formato
ALTER SESSION SET CONTAINER = FREEPDB1;
SET ECHO OFF
BEGIN
  FOR u IN (SELECT 1 FROM dba_users WHERE username = 'T6_INF') LOOP EXECUTE IMMEDIATE 'DROP USER t6_inf CASCADE'; END LOOP;
  FOR t IN (SELECT 1 FROM dba_tables WHERE owner = 'T6' AND table_name = 'C04_MEDIDA') LOOP EXECUTE IMMEDIATE 'DROP TABLE t6.c04_medida PURGE'; END LOOP;
END;
/
CREATE USER t6_inf IDENTIFIED BY "&PWD_CASO" DEFAULT TABLESPACE tbs_t6;
GRANT CREATE SESSION TO t6_inf;
GRANT SELECT ON t6.pedido TO t6_inf;
GRANT SELECT ON sys.v_$mystat TO t6_inf;
GRANT SELECT ON sys.v_$statname TO t6_inf;
GRANT SELECT ON sys.v_$parameter TO t6_inf;
CREATE TABLE t6.c04_medida (modo VARCHAR2(14), filas NUMBER, ms NUMBER, temp_escritos NUMBER, temp_leidos NUMBER, politica VARCHAR2(10)) TABLESPACE tbs_t6;
GRANT INSERT ON t6.c04_medida TO t6_inf;
SET ECHO ON
CREATE OR REPLACE TRIGGER t6.c04_legado AFTER LOGON ON t6_inf.SCHEMA
BEGIN
  EXECUTE IMMEDIATE 'ALTER SESSION SET workarea_size_policy = MANUAL';
  EXECUTE IMMEDIATE 'ALTER SESSION SET sort_area_size = 1048576';
END;
/
SET ECHO OFF
PROMPT == El ranking de 1 000 000 de pedidos por importe, como lo lanza la herramienta de informes ... ==
@@_informe LEGADO COMPLETO
SELECT modo, filas, ms, temp_escritos, temp_leidos, politica FROM t6.c04_medida;
EXIT
```

Cuarto mensaje:
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ cat scripts/t6/6.2/C04_informe-temp/_informe.sql
-- C04 · _informe.sql · ejecuta el informe como T6_INF y mide la sesión: &1 = etiqueta, &2 = COMPLETO | TOP100
-- Abre el cursor y trae TODAS las filas, como hace la herramienta de informes. Mide TEMP con V$MYSTAT.
CONNECT t6_inf/"&PWD_CASO"@//localhost:1521/freepdb1
SET SERVEROUTPUT ON
DECLARE
  TYPE t IS TABLE OF t6.pedido%ROWTYPE; c SYS_REFCURSOR; v t; n NUMBER := 0; t0 PLS_INTEGER; w0 NUMBER; r0 NUMBER;
  FUNCTION est(p VARCHAR2) RETURN NUMBER IS x NUMBER;
  BEGIN SELECT m.value INTO x FROM sys.v_$mystat m JOIN sys.v_$statname s ON s.statistic# = m.statistic# WHERE s.name = p; RETURN x; END;
BEGIN
  DBMS_APPLICATION_INFO.SET_MODULE('informes', '&1');
  w0 := est('physical writes direct temporary tablespace'); r0 := est('physical reads direct temporary tablespace');
  t0 := DBMS_UTILITY.GET_TIME;
  IF '&2' = 'TOP100' THEN
    OPEN c FOR SELECT /*+ t6_informe_top100 */ * FROM t6.pedido ORDER BY importe DESC FETCH FIRST 100 ROWS ONLY;
  ELSE
    OPEN c FOR SELECT /*+ t6_informe_completo */ * FROM t6.pedido ORDER BY importe DESC;
  END IF;
  LOOP FETCH c BULK COLLECT INTO v LIMIT 5000; n := n + v.COUNT; EXIT WHEN v.COUNT < 5000; END LOOP;
  CLOSE c;
  DECLARE ms NUMBER := (DBMS_UTILITY.GET_TIME - t0) * 10; w NUMBER := est('physical writes direct temporary tablespace') - w0;
          r NUMBER := est('physical reads direct temporary tablespace') - r0; pol VARCHAR2(10);
  BEGIN
    SELECT value INTO pol FROM sys.v_$parameter WHERE name = 'workarea_size_policy';
    INSERT INTO t6.c04_medida VALUES ('&1', n, ms, w, r, pol);
  END;
  COMMIT;
END;
/
CONNECT / AS SYSDBA
ALTER SESSION SET CONTAINER = FREEPDB1;
``````

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

Consulta complementaria de los cursores:

```sql
SELECT sql_id,
       child_number,
       executions,
       SUBSTR(sql_text, 1, 150) AS texto
FROM v$sql
WHERE LOWER(sql_text) LIKE '%t6_informe%'
  AND command_type = 3;
```

Inspección de los scripts originales:

```bash
cat scripts/t6/6.2/C04_informe-temp/provocar.sql
cat scripts/t6/6.2/C04_informe-temp/_informe.sql
```

Consulta complementaria del histograma:

```sql
SELECT
    ROUND(low_optimal_size / 1048576, 2) AS mb_min,
    ROUND(high_optimal_size / 1048576, 2) AS mb_max,
    optimal_executions,
    onepass_executions,
    multipasses_executions
FROM v$sql_workarea_histogram
WHERE onepass_executions > 0
   OR multipasses_executions > 0
ORDER BY low_optimal_size;
```

- **Dónde lo usé (parte, script o pregunta):** Parte C del Laboratorio 7. Caso C04.

- **Propósito (para qué lo necesitaba):** Investigar la ausencia de información en V$SQL_WORKAREA e intentar recuperar el tipo de pasada de la ordenación del informe mensual.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** La primera consulta busca en V$SQL las sentencias relacionadas con el informe, ampliando el filtro del script original. Los comandos cat permiten inspeccionar cómo se ejecuta y mide la ordenación. La última consulta busca estadísticas acumuladas de las áreas de trabajo que han necesitado una o varias pasadas, aunque no permite atribuirlas directamente al informe sin realizar mediciones adicionales.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):** 
docs/bitacora/lab7/evidencia/casos/20261212T170146Z_C04_diagnosticar.txt

## Entrada 9

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C04 solucionar
== Caso C04 ★ · El informe mensual se desborda a TEMP (ordenar sin memoria)
>> 6.2/C04_informe-temp/solucionar.sql  ->  salidas/C04_solucionar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO ON
SYS@FREE> DROP TRIGGER t6.c04_legado;

Trigger dropped.

SYS@FREE> SET ECHO OFF
== 1 · El mismo informe completo, ahora con la PGA automática ==
Connected.

PL/SQL procedure successfully completed.

Connected.

Session altered.

== 2 · El informe que de verdad necesita la pantalla: las 100 primeras filas ==
Connected.

PL/SQL procedure successfully completed.

Connected.

Session altered.

MODO                FILAS         MS TEMP_ESCRITOS TEMP_LEIDOS POLITICA
-------------- ---------- ---------- ------------- ----------- ----------
LEGADO            1000000       1510          5456        5456 MANUAL
AUTO_COMPLETO     1000000        460             0           0 AUTO
AUTO_TOP100           100         60             0           0 AUTO

3 rows selected.

   evidencia: docs/bitacora/lab7/evidencia/casos/20261212T171100Z_C04_solucionar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte C del Laboratorio 7. Caso C04. Fase de solución.

- **Propósito (para qué lo necesitaba):** Comprender y cuantificar las mejoras obtenidas mediante la gestión automática de la PGA y la reducción del informe a los 100 primeros resultados.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Permitir poder comprender que la eliminación del disparador heredado permite aprovechar la gestión automática de la memoria y evitar el uso de TEMP. También he aprendido que reducir los resultados a los que realmente necesita la aplicación permite disminuir todavía más el tiempo de ejecución.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):** No aplica (consulta pedagógica).

## Entrada 10

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C04 validar
== Caso C04 ★ · El informe mensual se desborda a TEMP (ordenar sin memoria)
>> 6.2/C04_informe-temp/validar.sql  ->  salidas/C04_validar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF FEEDBACK OFF

RESULTADO
--------------------------------------------------------------------------------------------------------------
OK    Sin disparador heredado que fuerce WORKAREA_SIZE_POLICY = MANUAL
OK    El informe de 100 filas no toca TEMP (0 bloques)
OK    Tiempo: 60 ms frente a 1510 ms del informe heredado
OK    La ordenación del TOP 100 se resolvió en memoria (OPTIMAL)
   evidencia: docs/bitacora/lab7/evidencia/casos/20261212T171734Z_C04_validar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte C del Laboratorio 7. Caso C04. Fase de validación.

- **Propósito (para qué lo necesitaba):** La interpretación de las cuatro comprobaciones de la validación y comprender el significado de una ordenación OPTIMAL.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Poder entender cómo validar una intervención mediante la comparación de las mismas métricas que permitieron diagnosticar el problema. En este caso, he comprobado la eliminación del disparador heredado, la reducción del tiempo de ejecución y la ausencia de operaciones sobre TEMP en el TOP 100.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):** No aplica (consulta pedagógica).

## Entrada 11

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C04 observar
== Caso C04 ★ · El informe mensual se desborda a TEMP (ordenar sin memoria)
>> 6.2/C04_informe-temp/observar.sql  ->  salidas/C04_observar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF

MODO           POLITICA        FILAS         MS TEMP_ESCRITOS TEMP_LEIDOS
-------------- ---------- ---------- ---------- ------------- -----------
LEGADO         MANUAL        1000000       1510          5456        5456
AUTO_COMPLETO  AUTO          1000000        460             0           0
AUTO_TOP100    AUTO              100         60             0           0

3 rows selected.

ETIQUETA   OPERATION_TYPE   MB_OPTIMO LAST_EXECU    OPTIMAS UNA_PASADA     VARIAS
---------- ---------------- --------- ---------- ---------- ---------- ----------
top100     SORT (v2)              0.0 OPTIMAL             1          0          0
completo   SORT (v2)             63.7 OPTIMAL             1          0          0

2 rows selected.

== Lo que debes retener ==
1. Ordenar, agrupar y los hash join usan un área de trabajo en la PGA: OPTIMAL, ONE PASS o MULTI-PASS.
2. Antes de dar más memoria, busca quién la limita (política MANUAL heredada, PGA_AGGREGATE_TARGET de la PDB).
3. Reducir antes de ordenar vale más que ordenar mejor: un TOP-N (SORT ORDER BY STOPKEY) necesita KB, no MB.
4. Variante de examen: «TEMP se llena»: V$TEMPSEG_USAGE dice quién; V$SQL_WORKAREA_ACTIVE, qué operación.
   evidencia: docs/bitacora/lab7/evidencia/casos/20261212T172018Z_C04_observar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte C del Laboratorio 7. Caso C04. Fase de observación.

- **Propósito (para qué lo necesitaba):** Comprender las diferencias de rendimiento y consumo de memoria entre las tres modalidades del informe, así como las vistas de diagnóstico de TEMP y PGA.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Poder comprender que la gestión automática de la memoria permite realizar la ordenación completa sin recurrir a TEMP. También he aprendido que una consulta TOP-N necesita conservar menos resultados durante la ordenación y que existen diferentes vistas de rendimiento para identificar las sesiones y operaciones que utilizan espacio temporal.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):** No aplica (consulta pedagógica).
