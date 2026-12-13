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
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261212T155312Z_00_preparar.txt
docs/bitacora/lab7/evidencia/herramientas/20261212T155320Z_t6-salud.txt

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

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261212T161724Z_C01_provocar.txt
docs/bitacora/lab7/evidencia/casos/20261212T161832Z_C01_entender.txt
docs/bitacora/lab7/evidencia/casos/20261212T162122Z_C01_diagnosticar.txt
docs/bitacora/lab7/evidencia/casos/20261212T162637Z_C01_solucionar.txt
docs/bitacora/lab7/evidencia/casos/20261212T162846Z_C01_validar.txt
docs/bitacora/lab7/evidencia/casos/20261212T162955Z_C01_observar.txt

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
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261212T164554Z_C03_provocar.txt
docs/bitacora/lab7/evidencia/casos/20261212T164732Z_C03_entender.txt
docs/bitacora/lab7/evidencia/casos/20261212T164826Z_C03_diagnosticar.txt
docs/bitacora/lab7/evidencia/casos/20261212T164916Z_C03_solucionar.txt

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

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261212T165010Z_C03_validar.txt
docs/bitacora/lab7/evidencia/casos/20261212T165402Z_C03_observar.txt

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

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261212T164554Z_C03_provocar.txt
docs/bitacora/lab7/evidencia/casos/20261212T164826Z_C03_diagnosticar.txt
docs/bitacora/lab7/evidencia/casos/20261212T164916Z_C03_solucionar.txt
docs/bitacora/lab7/evidencia/casos/20261212T165010Z_C03_validar.txt
docs/bitacora/lab7/evidencia/casos/20261212T165402Z_C03_observar.txt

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

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261212T165739Z_C04_provocar.txt
docs/bitacora/lab7/evidencia/casos/20261212T165858Z_C04_entender.txt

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
Las consultas complementarias se conservan en los prompts. No se dispone de una evidencia independiente de dichas consultas.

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

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261212T170146Z_C04_diagnosticar.txt
docs/bitacora/lab7/evidencia/casos/20261212T171100Z_C04_solucionar.txt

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

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261212T171734Z_C04_validar.txt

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

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261212T171100Z_C04_solucionar.txt
docs/bitacora/lab7/evidencia/casos/20261212T172018Z_C04_observar.txt

## Entrada 12

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C07 entender
== Caso C07 ★ · EXPLAIN PLAN dice índice; la ejecución real recorre la tabla
>> 6.3/C07_explain-miente/entender.sql  ->  salidas/C07_entender.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF

ETQ         BUSQUEDAS  MS_P50  MS_P95
---------- ---------- ------- -------
C07_V1             40    35.8    36.8

1 row selected.

== Lo que enseña desarrollo: EXPLAIN PLAN de «la misma» consulta, con una variable ==

PL/SQL procedure successfully completed.

Explained.

PLAN_TABLE_OUTPUT
----------------------------------------------------------------------------------------------------------------------------------
Plan hash value: 2982358210

----------------------------------------------------------------------------------
| Id  | Operation                            | Name         | Rows  | Cost (%CPU)|
----------------------------------------------------------------------------------
|   0 | SELECT STATEMENT                     |              |     1 |    94   (0)|
|   1 |  SORT AGGREGATE                      |              |     1 |            |
|   2 |   TABLE ACCESS BY INDEX ROWID BATCHED| PEDIDO       |    91 |    94   (0)|
|*  3 |    INDEX RANGE SCAN                  | IX_T6_PED_CP |    91 |     3   (0)|
----------------------------------------------------------------------------------

Predicate Information (identified by operation id):
---------------------------------------------------

   3 - access("CODIGO_POSTAL"=:CP)

15 rows selected.

-- Lectura: EXPLAIN PLAN no ejecuta ni mira el TIPO de la variable (la trata como texto): predice el índice.
   evidencia: docs/bitacora/lab7/evidencia/casos/20261212T172535Z_C07_entender.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte D del Laboratorio 7. Caso C07. Fase de comprensión.

- **Propósito (para qué lo necesitaba):** Comprender las operaciones del plan de ejecución estimado, la cardinalidad y los predicados de acceso y filtrado.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Enseña a interpretar las operaciones de un plan de ejecución, distinguiendo el acceso mediante índice, la recuperación de las filas mediante ROWID y la agregación. También he comprendido la diferencia entre los predicados de acceso y de filtrado, así como las limitaciones de EXPLAIN PLAN frente al plan realmente ejecutado.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261212T172438Z_C07_provocar.txt
docs/bitacora/lab7/evidencia/casos/20261212T172535Z_C07_entender.txt

## Entrada 13

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C07 diagnosticar
== Caso C07 ★ · EXPLAIN PLAN dice índice; la ejecución real recorre la tabla
>> 6.3/C07_explain-miente/diagnosticar.sql  ->  salidas/C07_diagnosticar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF SERVEROUTPUT OFF LINESIZE 170
== 1 · El cursor de la pantalla: SQL_ID, plan y coste por ejecución ==

SQL_ID        PLAN_HASH_VALUE EXECUTIONS  MS_EJEC  GETS_EJEC
------------- --------------- ---------- -------- ----------
0dbx7196jdajy      2571571058         40    36.13       5227

1 row selected.

== 2 · Su plan real, con los predicados ==

PLAN_TABLE_OUTPUT
------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  0dbx7196jdajy, child number 0
-------------------------------------
SELECT /*+ t6_cp_v1 */ COUNT(*), SUM(IMPORTE) FROM T6.PEDIDO WHERE
CODIGO_POSTAL = :B1

Plan hash value: 2571571058

---------------------------------------------------------------------
| Id  | Operation          | Name   | Rows  | Cost (%CPU)| Time     |
---------------------------------------------------------------------
|   0 | SELECT STATEMENT   |        |       |  1449 (100)|          |
|   1 |  SORT AGGREGATE    |        |     1 |            |          |
|*  2 |   TABLE ACCESS FULL| PEDIDO |    91 |  1449   (1)| 00:00:01 |
---------------------------------------------------------------------

Peeked Binds (identified by position):
--------------------------------------

   1 - :B1 (NUMBER): 30038

Predicate Information (identified by operation id):
---------------------------------------------------

   2 - filter(TO_NUMBER("CODIGO_POSTAL")=:B1)

Hint Report (identified by operation id / Query Block Name / Object Alias):
Total hints for statement: 1 (E - Syntax error (1))
---------------------------------------------------------------------------

   1 -  SEL$1
         E -  t6_cp_v1

SQL Analysis Report (identified by operation id/Query Block Name/Object Alias):
-------------------------------------------------------------------------------

   2 -  SEL$1 / "PEDIDO"@"SEL$1"
           -  The following columns have predicates which preclude their
              use as keys in index range scan. Consider rewriting the
              predicates.
                "CODIGO_POSTAL"

41 rows selected.

-- Lectura: filter(TO_NUMBER("CODIGO_POSTAL")=:B1). Oracle convierte la COLUMNA para compararla con un número:
-- el índice sobre CODIGO_POSTAL (texto) ya no sirve y se recorre la tabla entera en cada búsqueda.
   evidencia: docs/bitacora/lab7/evidencia/casos/20261212T172618Z_C07_diagnosticar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte D del Laboratorio 7. Caso C07. Fase de diagnóstico.

- **Propósito (para qué lo necesitaba):** Comprender las diferencias entre el plan estimado y el plan real, identificar la conversión implícita de tipos y estudiar las posibles soluciones.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Permitir comprender que una diferencia entre el tipo de dato de la columna y el de la variable de enlace puede provocar una conversión implícita. En este caso, Oracle aplica TO_NUMBER sobre la columna indexada, impidiendo el acceso directo mediante el índice convencional y realizando un recorrido completo de la tabla. También he aprendido que corregir el tipo de la variable puede resolver el problema sin modificar la estructura de la base de datos.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261212T172618Z_C07_diagnosticar.txt

## Entrada 14

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C07 solucionar
== Caso C07 ★ · EXPLAIN PLAN dice índice; la ejecución real recorre la tabla
>> 6.3/C07_explain-miente/solucionar.sh  ->  salidas/C07_solucionar.txt
[APP]
[APP] T6_APP> SET ECHO OFF
[APP]
[APP] PL/SQL procedure successfully completed.
[APP]
[DBA]
[DBA] SYS> ALTER SESSION SET CONTAINER = FREEPDB1;
[DBA]
[DBA] Session altered.
[DBA]
[DBA] SYS> SET SERVEROUTPUT OFF LINESIZE 170
[DBA] SYS> SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(
[DBA]   2    (SELECT sql_id FROM v$sql WHERE sql_text LIKE 'SELECT /*+ t6_cp_v2 */%' AND ROWNUM = 1), NULL, 'TYPICAL -BYTES'));
[DBA]
[DBA] PLAN_TABLE_OUTPUT
[DBA] ------------------------------------------------------------------------------------------------------------------------------------------------------
[DBA] SQL_ID  53mx77snb43uw, child number 0
[DBA] -------------------------------------
[DBA] SELECT /*+ t6_cp_v2 */ COUNT(*), SUM(IMPORTE) FROM T6.PEDIDO WHERE
[DBA] CODIGO_POSTAL = :B1
[DBA]
[DBA] Plan hash value: 2982358210
[DBA]
[DBA] ---------------------------------------------------------------------------------------------
[DBA] | Id  | Operation                            | Name         | Rows  | Cost (%CPU)| Time     |
[DBA] ---------------------------------------------------------------------------------------------
[DBA] |   0 | SELECT STATEMENT                     |              |       |    94 (100)|          |
[DBA] |   1 |  SORT AGGREGATE                      |              |     1 |            |          |
[DBA] |   2 |   TABLE ACCESS BY INDEX ROWID BATCHED| PEDIDO       |    91 |    94   (0)| 00:00:01 |
[DBA] |*  3 |    INDEX RANGE SCAN                  | IX_T6_PED_CP |    91 |     3   (0)| 00:00:01 |
[DBA] ---------------------------------------------------------------------------------------------
[DBA]
[DBA] Predicate Information (identified by operation id):
[DBA] ---------------------------------------------------
[DBA]
[DBA]    3 - access("CODIGO_POSTAL"=:B1)
[DBA]
[DBA] Hint Report (identified by operation id / Query Block Name / Object Alias):
[DBA] Total hints for statement: 1 (E - Syntax error (1))
[DBA] ---------------------------------------------------------------------------
[DBA]
[DBA]    1 -  SEL$1
[DBA]          E -  t6_cp_v2
[DBA]
[DBA] 28 rows selected.
[DBA]
[DBA] SYS> EXIT
   evidencia: docs/bitacora/lab7/evidencia/casos/20261212T172830Z_C07_solucionar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte D del Laboratorio 7. Caso C07. Fase de solución.

- **Propósito (para qué lo necesitaba):** Comprender el cambio del plan de ejecución tras corregir el tipo de dato de la variable de enlace y estudiar la recuperación del acceso mediante el índice existente.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Permitir poder asimilar como corregir el tipo de dato de la variable de enlace permite eliminar la conversión implícita sobre la columna y recuperar el acceso mediante el índice existente. También he aprendido la utilidad del atributo %TYPE para mantener la coherencia entre los tipos de datos del código PL/SQL y los de las columnas de la base de datos.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261212T172830Z_C07_solucionar.txt

## Entrada 15

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C07 validar
== Caso C07 ★ · EXPLAIN PLAN dice índice; la ejecución real recorre la tabla
>> 6.3/C07_explain-miente/validar.sql  ->  salidas/C07_validar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF FEEDBACK OFF

RESULTADO
--------------------------------------------------------------------------------------------------------------
OK    V2 usa el índice IX_T6_PED_CP (INDEX RANGE SCAN)
OK    Lecturas por búsqueda: 95 frente a 5227
OK    Latencia p95 de la web: .5 ms frente a 36.8 ms
   evidencia: docs/bitacora/lab7/evidencia/casos/20261212T173150Z_C07_validar.txt
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C07 observar
== Caso C07 ★ · EXPLAIN PLAN dice índice; la ejecución real recorre la tabla
>> 6.3/C07_explain-miente/observar.sql  ->  salidas/C07_observar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF SERVEROUTPUT OFF

Explained.

PLAN_TABLE_OUTPUT
----------------------------------------------------------------------------------------------------------------------------------
Plan hash value: 3277087581

--------------------------------------------
| Id  | Operation         | Name   | Rows  |
--------------------------------------------
|   0 | SELECT STATEMENT  |        | 50000 |
|*  1 |  TABLE ACCESS FULL| PEDIDO | 50000 |
--------------------------------------------

Predicate Information (identified by operation id):
---------------------------------------------------

   1 - filter(SYS_EXTRACT_UTC(INTERNAL_FUNCTION("FECHA_PEDIDO"))>=SYS_EX
              TRACT_UTC(SYSTIMESTAMP(6)-INTERVAL'+01 00:00:00' DAY(2) TO SECOND(0)))

14 rows selected.

Explained.

PLAN_TABLE_OUTPUT
----------------------------------------------------------------------------------------------------------------------------------
Plan hash value: 1647824542

-----------------------------------------------------------------------
| Id  | Operation                           | Name            | Rows  |
-----------------------------------------------------------------------
|   0 | SELECT STATEMENT                    |                 |     1 |
|   1 |  TABLE ACCESS BY INDEX ROWID BATCHED| PEDIDO          |     1 |
|*  2 |   INDEX RANGE SCAN                  | IX_T6_PED_FECHA |     1 |
-----------------------------------------------------------------------

Predicate Information (identified by operation id):
---------------------------------------------------

   2 - access("FECHA_PEDIDO">=SYSDATE@!-1)

14 rows selected.

== Lo que debes retener ==
1. EXPLAIN PLAN predice (no ejecuta, no conoce el tipo ni el valor de la variable). DISPLAY_CURSOR cuenta lo que pasó.
2. Un TO_NUMBER, TO_CHAR o INTERNAL_FUNCTION sobre la COLUMNA en «Predicate Information» = el índice no sirve.
3. La cura es el tipo correcto en la aplicación (un solo cambio). Un índice basado en función sería tapar el defecto.
4. Con la herramienta del kit: t6 top 5 elapsed t6_cp  →  t6 plan SQL_ID   (playbook PB-2).
   evidencia: docs/bitacora/lab7/evidencia/casos/20261212T173154Z_C07_observar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte D del Laboratorio 7. Caso C07.

- **Propósito (para qué lo necesitaba):** Cuantificar la mejora obtenida al corregir el tipo de la variable de enlace y comprender cómo afectan las conversiones implícitas a las rutas de acceso.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Poder aprender a cuantificar la mejora de una consulta mediante las lecturas lógicas y la latencia p95. También he comprendido que las conversiones implícitas no afectan únicamente a las columnas de texto, sino que pueden afectar a las fechas y dificultar el aprovechamiento de los índices existentes.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261212T173150Z_C07_validar.txt
docs/bitacora/lab7/evidencia/casos/20261212T173154Z_C07_observar.txt

## Entrada 16

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

Primer prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~
$ cd ~/oracle-database-lab
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ docker ps -a
CONTAINER ID   IMAGE                                                COMMAND                  CREATED       STATUS                      PORTS     NAMES
9facb78e8b70   container-registry.oracle.com/database/free:latest   "/bin/bash -c $SCRIP…"   3 weeks ago   Exited (143) 18 hours ago             oralab-26ai
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ docker start oralab-26ai
oralab-26ai
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ docker ps
CONTAINER ID   IMAGE                                                COMMAND                  CREATED       STATUS                    PORTS                                         NAMES
9facb78e8b70   container-registry.oracle.com/database/free:latest   "/bin/bash -c $SCRIP…"   3 weeks ago   Up 13 seconds (healthy)   0.0.0.0:1521->1521/tcp, [::]:1521->1521/tcp   oralab-26ai
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ git status -sb
git log -3 --oneline
## perf/7-optimizacion...origin/perf/7-optimizacion
 M docs/bitacora/lab7-ia.md
?? docs/bitacora/lab7/evidencia/casos/20261212T172438Z_C07_provocar.txt
?? docs/bitacora/lab7/evidencia/casos/20261212T172535Z_C07_entender.txt
?? docs/bitacora/lab7/evidencia/casos/20261212T172618Z_C07_diagnosticar.txt
?? docs/bitacora/lab7/evidencia/casos/20261212T172830Z_C07_solucionar.txt
?? docs/bitacora/lab7/evidencia/casos/20261212T173150Z_C07_validar.txt
?? docs/bitacora/lab7/evidencia/casos/20261212T173154Z_C07_observar.txt
c9ebc4a (HEAD -> perf/7-optimizacion, origin/perf/7-optimizacion) docs(perf): complete SQL parsing and PGA optimization cases C03 and C04
316d7f1 docs(perf): complete C01 CPU contention and pool sizing
b91c9bf chore(perf): add Lab 7 kit, AI declaration and answers template
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C08 provocar
== Caso C08 ★ · El optimizador cree 3 filas y son 56 (E-Rows frente a A-Rows)
>> 6.3/C08_e-rows-a-rows/provocar.sql  ->  salidas/C08_provocar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF SERVEROUTPUT OFF

PL/SQL procedure successfully completed.

RESULTADO
--------------------------------------------------------------------------------------------------------------
Listado ejecutado: 599 filas

1 row selected.

   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T112711Z_C08_provocar.txt
```

Segundo prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C08 entender
== Caso C08 ★ · El optimizador cree 3 filas y son 56 (E-Rows frente a A-Rows)
>> 6.3/C08_e-rows-a-rows/entender.sql  ->  salidas/C08_entender.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF
== La realidad ==

CLIENTES_REALES
---------------
             56

1 row selected.

MAX_COMUNIDADES_POR_CIUDAD
--------------------------
                         1

1 row selected.

== Lo que sabe el optimizador de cada columna POR SEPARADO ==

COLUMN_NAME      NUM_DISTINCT HISTOGRAM
---------------- ------------ ---------------
CIUDAD                   2000 NONE
COMUNIDAD                  18 NONE

2 rows selected.

  NUM_ROWS ESTIMACION_INDEPENDIENTE
---------- ------------------------
    100000                      2.9

1 row selected.

-- Lectura: 100 000 × 1/2 000 × 1/17 ≈ 3 clientes. Son 56: el error está en suponer que son independientes.
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T112804Z_C08_entender.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte D del Laboratorio 7. Caso C08.

- **Propósito (para qué lo necesitaba):** Comprender el cálculo de la cardinalidad y la selectividad de los predicados, así como el efecto de la correlación entre las columnas CIUDAD y COMUNIDAD.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Permite la comprensión del procedimiento del cálculo de la  cardinalidad a partir de las selectividades de las columnas. También se ha podido asimilar como la multiplicación de las selectividades puede producir estimaciones incorrectas cuando existe una dependencia entre los datos, como ocurre entre una ciudad y su comunidad. A parte, Se ha podido identificar una discrepancia entre el número de comunidades registrado en las estadísticas y el empleado en el cálculo explicativo del script.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T112711Z_C08_provocar.txt
docs/bitacora/lab7/evidencia/casos/20261213T112804Z_C08_entender.txt

## Entrada 17 — Diagnóstico complementario de C08

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

Primer prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C08 diagnosticar
== Caso C08 ★ · El optimizador cree 3 filas y son 56 (E-Rows frente a A-Rows)
>> 6.3/C08_e-rows-a-rows/diagnosticar.sql  ->  salidas/C08_diagnosticar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF SERVEROUTPUT OFF LINESIZE 170

PLAN_TABLE_OUTPUT
------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  5qgz1p0cut7mx, child number 0

BEGIN DBMS_OUTPUT.DISABLE; END;

NOTE: cannot fetch plan for SQL_ID: 5qgz1p0cut7mx, CHILD_NUMBER: 0
      Please verify value of SQL_ID and CHILD_NUMBER;
      It could also be that the plan is no longer in cursor cache (check v$sql_plan)

8 rows selected.

-- Lectura: lee de dentro afuera. La PRIMERA línea donde E-Rows (× Starts) se aleja de A-Rows es la del filtro
-- ciudad + comunidad sobre CLIENTE. Todo lo que está encima hereda el error (pedidos estimados frente a reales).
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T113506Z_C08_diagnosticar.txt
```

Segundo prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ cat scripts/t6/6.3/C08_e-rows-a-rows/diagnosticar.sql
cat scripts/t6/6.3/C08_e-rows-a-rows/provocar.sql
-- C08 · diagnosticar · el plan real línea a línea: dónde empieza la mala estimación (E-Rows × Starts frente a A-Rows)
@@../../_formato
ALTER SESSION SET CONTAINER = FREEPDB1;
SET ECHO OFF SERVEROUTPUT OFF LINESIZE 170
SELECT plan_table_output FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(
  (SELECT sql_id FROM v$sql WHERE sql_text LIKE 'SELECT /*+ GATHER_PLAN_STATISTICS t6_c08_antes%' AND ROWNUM = 1),
  NULL, 'ALLSTATS LAST +PREDICATE -NOTE'));
PROMPT -- Lectura: lee de dentro afuera. La PRIMERA línea donde E-Rows (× Starts) se aleja de A-Rows es la del filtro
PROMPT -- ciudad + comunidad sobre CLIENTE. Todo lo que está encima hereda el error (pedidos estimados frente a reales).
EXIT
-- C08 · provocar · el listado de pedidos de los clientes de una ciudad y su comunidad (Ciudad0042, COM09)
-- CIUDAD y COMUNIDAD están correlacionadas (cada ciudad está en una sola comunidad), pero el optimizador no lo sabe.
-- Efectos: estadísticas de T6.CLIENTE sin histogramas ni grupos de columnas (el punto de partida). Errores esperados: ninguno
@@../../_formato
ALTER SESSION SET CONTAINER = FREEPDB1;
SET ECHO OFF SERVEROUTPUT OFF
BEGIN
  FOR e IN (SELECT extension FROM dba_stat_extensions WHERE owner = 'T6' AND table_name = 'CLIENTE' AND creator = 'USER') LOOP
    DBMS_STATS.DROP_EXTENDED_STATS('T6', 'CLIENTE', e.extension); END LOOP;
  DBMS_STATS.GATHER_TABLE_STATS('T6', 'CLIENTE', method_opt => 'FOR ALL COLUMNS SIZE 1', no_invalidate => FALSE);
END;
/
SET TERMOUT OFF
SELECT /*+ GATHER_PLAN_STATISTICS t6_c08_antes */ c.id_cliente, c.nombre, p.id_pedido, p.importe
  FROM t6.cliente c JOIN t6.pedido p ON p.id_cliente = c.id_cliente
 WHERE c.ciudad = 'Ciudad0042' AND c.comunidad = 'COM09';
SET TERMOUT ON
SELECT 'Listado ejecutado: ' || rows_processed || ' filas' AS resultado FROM v$sql WHERE sql_text LIKE 'SELECT /*+ GATHER_PLAN_STATISTICS t6_c08_antes%';
EXIT
```

Tercer prompt:

```text
11:36:19 E021 SYS@FREE> SET LINESIZE 200
SET PAGESIZE 100

COLUMN sql_id FORMAT A13
COLUMN texto FORMAT A100

SELECT sql_id,
       child_number,
       plan_hash_value,
       executions,
       rows_processed,
       SUBSTR(sql_text, 1, 100) AS texto
FROM v$sql
WHERE sql_text LIKE
      'SELECT /*+ GATHER_PLAN_STATISTICS t6_c08_antes%'
  AND command_type = 3
ORDER BY last_active_time DESC;11:36:22 E021 SYS@FREE> 11:36:22 E021 SYS@FREE> 11:36:22 E021 SYS@FREE> 11:36:22 E021 SYS@FREE> 11:36:22 E021 SYS@FREE> 11:36:22 E021 SYS@FREE> 11:36:22   2  11:36:22   3  11:36:22   4  11:36:22   5  11:36:22   6  11:36:22   7  11:36:22   8  11:36:22   9  11:36:22  10  11:36:22  11

no rows selected
```

Cuarto prompt:

```text
11:36:47 E021 SYS@FREE> COLUMN texto FORMAT A100

SELECT sql_id,
       child_number,
       plan_hash_value,
       executions,
       rows_processed,
       SUBSTR(sql_text, 1, 100) AS texto
FROM v$sql
WHERE LOWER(sql_text) LIKE '%t6_c08_antes%'
  AND command_type = 3
  AND LOWER(sql_text) NOT LIKE '%v$sql%'
ORDER BY last_active_time DESC;11:36:49 E021 SYS@FREE> 11:36:49 E021 SYS@FREE> 11:36:49   2  11:36:49   3  11:36:49   4  11:36:49   5  11:36:49   6  11:36:49   7  11:36:49   8  11:36:49   9  11:36:49  10  11:36:49  11

no rows selected
```

Quinto prompt:

Archivo de texto íntegro facilitado a ChatGPT:
Texto pegado(20261213-113745).txt

Se conserva su contenido en el siguiente archivo del repositorio:

[C08_diagnostico_complementario_20261213.txt](lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt)

SHA-256:
d2930967bbaf52e8224fd5f016d397bc3e00d9354d676856450adc27ce1a91ed

Sexto prompt:

```text
# Selected text:

## Selection 1
Si no está allí, no pasa nada: conservaremos el archivo original que has compartido y lo incorporaremos a la evidencia cuando lo tengas guardado localmente.

## My request:
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ ls -l "/mnt/c/Users/JUAN CARLOS/Downloads/Texto pegado(20261213-113745).txt"
ls: cannot access '/mnt/c/Users/JUAN CARLOS/Downloads/Texto pegado(20261213-113745).txt': No such file or directory
```

Séptimo prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ ls -l "/mnt/c/Users/JUAN CARLOS/Downloads/Texto pegado(20261213-113745).txt"
ls: cannot access '/mnt/c/Users/JUAN CARLOS/Downloads/Texto pegado(20261213-113745).txt': No such file or directory
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ cp "/mnt/c/Users/JUAN CARLOS/Downloads/C08_diagnostico_complementario_20261213.txt" \
docs/bitacora/lab7/evidencia/casos/
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ ls -lh docs/bitacora/lab7/evidencia/casos/*C08*
-rw-r--r-- 1 juan_carlos juan_carlos 489 Dec 13 12:27 docs/bitacora/lab7/evidencia/casos/20261213T112711Z_C08_provocar.txt
-rw-r--r-- 1 juan_carlos juan_carlos 922 Dec 13 12:28 docs/bitacora/lab7/evidencia/casos/20261213T112804Z_C08_entender.txt
-rw-r--r-- 1 juan_carlos juan_carlos 990 Dec 13 12:35 docs/bitacora/lab7/evidencia/casos/20261213T113506Z_C08_diagnosticar.txt
-rwxr-xr-x 1 juan_carlos juan_carlos 60K Dec 13 12:39 docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ sha256sum docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
d2930967bbaf52e8224fd5f016d397bc3e00d9354d676856450adc27ce1a91ed  docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

Inspección de los scripts originales:

```bash
cat scripts/t6/6.3/C08_e-rows-a-rows/diagnosticar.sql
cat scripts/t6/6.3/C08_e-rows-a-rows/provocar.sql
```

Primera consulta complementaria:

```sql
SET LINESIZE 200
SET PAGESIZE 100

COLUMN sql_id FORMAT A13
COLUMN texto FORMAT A100

SELECT sql_id,
       child_number,
       plan_hash_value,
       executions,
       rows_processed,
       SUBSTR(sql_text, 1, 100) AS texto
FROM v$sql
WHERE sql_text LIKE
      'SELECT /*+ GATHER_PLAN_STATISTICS t6_c08_antes%'
  AND command_type = 3
ORDER BY last_active_time DESC;
```

Segunda consulta complementaria:

```sql
COLUMN texto FORMAT A100

SELECT sql_id,
       child_number,
       plan_hash_value,
       executions,
       rows_processed,
       SUBSTR(sql_text, 1, 100) AS texto
FROM v$sql
WHERE LOWER(sql_text) LIKE '%t6_c08_antes%'
  AND command_type = 3
  AND LOWER(sql_text) NOT LIKE '%v$sql%'
ORDER BY last_active_time DESC;
```

Reejecución controlada y recuperación del plan:

```sql
SET LINESIZE 200
SET PAGESIZE 100
SET FEEDBACK ON

SELECT /*+ GATHER_PLAN_STATISTICS t6_c08_antes */
       c.id_cliente, c.nombre,
       p.id_pedido, p.importe
FROM t6.cliente c
JOIN t6.pedido p ON p.id_cliente = c.id_cliente
WHERE c.ciudad = 'Ciudad0042'
  AND c.comunidad = 'COM09';

SELECT plan_table_output
FROM TABLE(
    DBMS_XPLAN.DISPLAY_CURSOR(
        NULL,
        NULL,
        'ALLSTATS LAST +PREDICATE -NOTE'
    )
);
```

Incorporación y verificación de la evidencia:

```bash
cp "/mnt/c/Users/JUAN CARLOS/Downloads/C08_diagnostico_complementario_20261213.txt" \
docs/bitacora/lab7/evidencia/casos/

ls -lh docs/bitacora/lab7/evidencia/casos/*C08*

sha256sum docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
```

Ajuste de permisos propuesto:

```bash
chmod 644 docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
```

- **Dónde lo usé (parte, script o pregunta):** Parte D del Laboratorio 7. Caso C08. 

- **Propósito (para qué lo necesitaba):** Investigar por qué el diagnóstico oficial no recuperaba el plan de la consulta objetivo, localizar el cursor correcto y obtener las estadísticas reales de ejecución antes de crear las estadísticas extendidas.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):**
- Las dos consultas sobre V$SQL intentan identificar el cursor mediante su etiqueta, primero con un patrón exacto y posteriormente con una búsqueda más flexible. Ambas devolvieron cero resultados.
- La reejecución del SELECT original permite recopilar nuevamente las estadísticas de ejecución sin modificar las estadísticas de la tabla.
- GATHER_PLAN_STATISTICS recopila las métricas reales de las operaciones.
- DISPLAY_CURSOR con ALLSTATS LAST permite comparar las filas estimadas con las reales de la última ejecución recuperada.
- La operación ID 3 presenta una estimación de 3 filas frente a 56 reales, identificando el filtro de comunidad como origen de la desviación.
- La comprobación SHA-256 permite verificar que el archivo incorporado conserva el contenido de la copia descargada.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencia oficial: docs/bitacora/lab7/evidencia/casos/20261213T113506Z_C08_diagnosticar.txt
Evidencia complementaria: docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt

La evidencia complementaria contiene el identificador E021, la consulta ejecutada, las 599 filas devueltas y el plan real recuperado. No dispone de la cabecera completa generada automáticamente por el kit.

Las dos búsquedas infructuosas en V$SQL quedaron registradas en la conversación con ChatGPT, sin archivo spool independiente.

No se modificaron los scripts originales ni se volvieron a recopilar estadísticas durante el diagnóstico complementario.

El plan recuperado corresponde a una nueva ejecución de la consulta original antes de aplicar la optimización.

## Entrada 18

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C08 solucionar
== Caso C08 ★ · El optimizador cree 3 filas y son 56 (E-Rows frente a A-Rows)
>> 6.3/C08_e-rows-a-rows/solucionar.sql  ->  salidas/C08_solucionar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET SERVEROUTPUT OFF LINESIZE 170
SYS@FREE> COLUMN extension_name FORMAT A30
SYS@FREE> SELECT DBMS_STATS.CREATE_EXTENDED_STATS('T6', 'CLIENTE', '(CIUDAD, COMUNIDAD)') AS extension_name FROM dual;

EXTENSION_NAME
------------------------------
SYS_STUBJHRJ63BYYQ61EBQAQU2TM_

1 row selected.

SYS@FREE> EXEC DBMS_STATS.GATHER_TABLE_STATS('T6', 'CLIENTE', method_opt => 'FOR ALL COLUMNS SIZE 1 FOR COLUMNS SIZE 1 (CIUDAD, COMUNIDAD)', no_invalidate => FALSE)

PL/SQL procedure successfully completed.

SYS@FREE> SET TERMOUT OFF
SYS@FREE> SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(format => 'ALLSTATS LAST +PREDICATE -NOTE'));

PLAN_TABLE_OUTPUT
------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  bz87sqwh232tx, child number 0
-------------------------------------
SELECT /*+ GATHER_PLAN_STATISTICS t6_c08_despues */ c.id_cliente,
c.nombre, p.id_pedido, p.importe   FROM t6.cliente c JOIN t6.pedido p
ON p.id_cliente = c.id_cliente  WHERE c.ciudad = 'Ciudad0042' AND
c.comunidad = 'COM09'

Plan hash value: 2405883318

---------------------------------------------------------------------------------------------------------------------
| Id  | Operation                             | Name              | Starts | E-Rows | A-Rows |   A-Time   | Buffers |
---------------------------------------------------------------------------------------------------------------------
|   0 | SELECT STATEMENT                      |                   |      1 |        |    599 |00:00:00.01 |     850 |
|   1 |  NESTED LOOPS                         |                   |      1 |    496 |    599 |00:00:00.01 |     850 |
|   2 |   NESTED LOOPS                        |                   |      1 |    500 |    599 |00:00:00.01 |     252 |
|*  3 |    TABLE ACCESS BY INDEX ROWID BATCHED| CLIENTE           |      1 |     50 |     56 |00:00:00.01 |      58 |
|*  4 |     INDEX RANGE SCAN                  | IX_T6_CLI_CIUDAD  |      1 |     50 |     56 |00:00:00.01 |       2 |
|*  5 |    INDEX RANGE SCAN                   | IX_T6_PED_CLIENTE |     56 |     10 |    599 |00:00:00.01 |     194 |
|   6 |   TABLE ACCESS BY INDEX ROWID         | PEDIDO            |    599 |     10 |    599 |00:00:00.01 |     598 |
---------------------------------------------------------------------------------------------------------------------

Predicate Information (identified by operation id):
---------------------------------------------------

   3 - filter("C"."COMUNIDAD"='COM09')
   4 - access("C"."CIUDAD"='Ciudad0042')
   5 - access("P"."ID_CLIENTE"="C"."ID_CLIENTE")

28 rows selected.

SYS@FREE> EXIT
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T114349Z_C08_solucionar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte D del Laboratorio 7. Caso C08.

- **Propósito (para qué lo necesitaba):**
Comprender el funcionamiento de las estadísticas
extendidas, cuantificar la mejora de cardinalidad
y comparar los planes anteriores y posteriores
a la intervención.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Permitir la comprensión de que las estadísticas extendidas permiten representar conjuntamente columnas correlacionadas. Al crear el grupo CIUDAD y COMUNIDAD, la estimación pasa de 3 a 50 clientes frente a los 56 reales. También se ha podido aprender como una mejora de cardinalidad no implica necesariamente un cambio del plan ni una reducción inmediata del tiempo de ejecución.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Archivos analizados:
docs/bitacora/lab7/evidencia/casos/20261213T114349Z_C08_solucionar.txt
docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt

## Entrada 19

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C08 validar
== Caso C08 ★ · El optimizador cree 3 filas y son 56 (E-Rows frente a A-Rows)
>> 6.3/C08_e-rows-a-rows/validar.sql  ->  salidas/C08_validar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF FEEDBACK OFF

RESULTADO
--------------------------------------------------------------------------------------------------------------
OK    Existe el grupo de columnas (CIUDAD, COMUNIDAD) en T6.CLIENTE
OK    La estimación de clientes es ahora 50 (reales: 56)
OK    Antes, la estimación era 3 (el error que había que encontrar)
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T114443Z_C08_validar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte D del Laboratorio 7. Caso C08.

- **Propósito (para qué lo necesitaba):** Interpretar las comprobaciones oficiales y verificar la corrección del error de cardinalidad mediante las estadísticas extendidas.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Poder comprobar como la creación del grupo de columnas ha permitido reducir considerablemente el error de cardinalidad. La estimación ha pasado de 3 a 50 clientes frente a los 56 reales. También, la comprensión de que la validación de una optimización debe realizarse utilizando las métricas relacionadas con el problema diagnosticado, que en este caso es la precisión de las estimaciones del optimizador.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Archivo analizado: docs/bitacora/lab7/evidencia/casos/20261213T114443Z_C08_validar.txt

## Entrada 20

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C08 observar
== Caso C08 ★ · El optimizador cree 3 filas y son 56 (E-Rows frente a A-Rows)
>> 6.3/C08_e-rows-a-rows/observar.sql  ->  salidas/C08_observar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF

EXTENSION_NAME                 EXTENSION                  CREATO DRO
------------------------------ -------------------------- ------ ---
SYS_STUBJHRJ63BYYQ61EBQAQU2TM_ ("CIUDAD","COMUNIDAD")     USER   YES

1 row selected.

COLUMN_NAME                      NUM_DISTINCT HISTOGRAM
-------------------------------- ------------ ---------------
SYS_STUBJHRJ63BYYQ61EBQAQU2TM_           2000 NONE

1 row selected.

== Lo que debes retener ==
1. Técnica maestra: E-Rows × Starts frente a A-Rows, de dentro afuera. La primera línea que se desvía es la causa.
2. Columnas correlacionadas: el optimizador multiplica selectividades y SUBESTIMA. Cura: grupo de columnas.
3. El grupo de columnas es una columna virtual oculta (SYS_STU...): cuenta las COMBINACIONES distintas.
4. Variante de examen: DBMS_STATS.SEED_COL_USAGE + REPORT_COL_USAGE descubren qué grupos crear.
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T114658Z_C08_observar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**
No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):**
Parte D del Laboratorio 7. Caso C08.
Fase de observación. Preguntas oficiales 10 y 11.

- **Propósito (para qué lo necesitaba):** Comprender la representación interna de las estadísticas extendidas, interpretar el número de combinaciones distintas y relacionarlo con la estimación de cardinalidad.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Permitir la comprensión de como Oracle representa las estadísticas de un grupo de columnas mediante una columna virtual oculta. La extensión creada contiene 2.000 combinaciones distintas, lo que permite justificar la estimación de 50 clientes sobre una tabla de 100.000 registros. También he aprendido que existen procedimientos para identificar posibles grupos de columnas candidatos a estadísticas extendidas.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Archivo analizado: docs/bitacora/lab7/evidencia/casos/20261213T114658Z_C08_observar.txt

## Entrada 21 — Preservación de la integridad documental

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

Primer prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ git add docs/bitacora/lab7-ia.md
git add docs/bitacora/lab7/evidencia/casos/*_C07_*.txt
git add docs/bitacora/lab7/evidencia/casos/*_C08_*.txt
git add docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
warning: in the working copy of 'docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt', CRLF will be replaced by LF the next time Git touches it
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ git status -sb
git diff --cached --stat
## perf/7-optimizacion...origin/perf/7-optimizacion
M  docs/bitacora/lab7-ia.md
A  docs/bitacora/lab7/evidencia/casos/20261212T172438Z_C07_provocar.txt
A  docs/bitacora/lab7/evidencia/casos/20261212T172535Z_C07_entender.txt
A  docs/bitacora/lab7/evidencia/casos/20261212T172618Z_C07_diagnosticar.txt
A  docs/bitacora/lab7/evidencia/casos/20261212T172830Z_C07_solucionar.txt
A  docs/bitacora/lab7/evidencia/casos/20261212T173150Z_C07_validar.txt
A  docs/bitacora/lab7/evidencia/casos/20261212T173154Z_C07_observar.txt
A  docs/bitacora/lab7/evidencia/casos/20261213T112711Z_C08_provocar.txt
A  docs/bitacora/lab7/evidencia/casos/20261213T112804Z_C08_entender.txt
A  docs/bitacora/lab7/evidencia/casos/20261213T113506Z_C08_diagnosticar.txt
A  docs/bitacora/lab7/evidencia/casos/20261213T114349Z_C08_solucionar.txt
A  docs/bitacora/lab7/evidencia/casos/20261213T114443Z_C08_validar.txt
A  docs/bitacora/lab7/evidencia/casos/20261213T114658Z_C08_observar.txt
A  docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
 docs/bitacora/lab7-ia.md                                         | 883 +++++++++++++++++++++++++++++
 .../lab7/evidencia/casos/20261212T172438Z_C07_provocar.txt       |  14 +
 .../lab7/evidencia/casos/20261212T172535Z_C07_entender.txt       |  42 ++
 .../lab7/evidencia/casos/20261212T172618Z_C07_diagnosticar.txt   |  65 +++
 .../lab7/evidencia/casos/20261212T172830Z_C07_solucionar.txt     |  49 ++
 .../lab7/evidencia/casos/20261212T173150Z_C07_validar.txt        |  14 +
 .../lab7/evidencia/casos/20261212T173154Z_C07_observar.txt       |  56 ++
 .../lab7/evidencia/casos/20261213T112711Z_C08_provocar.txt       |  17 +
 .../lab7/evidencia/casos/20261213T112804Z_C08_entender.txt       |  38 ++
 .../lab7/evidencia/casos/20261213T113506Z_C08_diagnosticar.txt   |  23 +
 .../lab7/evidencia/casos/20261213T114349Z_C08_solucionar.txt     |  57 ++
 .../lab7/evidencia/casos/20261213T114443Z_C08_validar.txt        |  14 +
 .../lab7/evidencia/casos/20261213T114658Z_C08_observar.txt       |  26 +
 .../evidencia/casos/C08_diagnostico_complementario_20261213.txt  | 676 ++++++++++++++++++++++
 14 files changed, 1974 insertions(+)
```

Segundo prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ sha256sum docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
d2930967bbaf52e8224fd5f016d397bc3e00d9354d676856450adc27ce1a91ed  docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ git show :docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt | sha256sum
d025f80f217a06a6dc4ad32deab48fe16f94a43aa77f3a6f8f6b2f7a56311140  -
```

Tercer prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ sha256sum docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
d2930967bbaf52e8224fd5f016d397bc3e00d9354d676856450adc27ce1a91ed  docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ git show :docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt | sha256sum
d025f80f217a06a6dc4ad32deab48fe16f94a43aa77f3a6f8f6b2f7a56311140  -
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ nano .gitattributes
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ git add .gitattributes

git add --renormalize -- docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ git check-attr text -- docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt: text: unset
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ sha256sum docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt

git show :docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt | sha256sum
d2930967bbaf52e8224fd5f016d397bc3e00d9354d676856450adc27ce1a91ed  docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
d2930967bbaf52e8224fd5f016d397bc3e00d9354d676856450adc27ce1a91ed  -
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ git status -sb
git diff --cached --stat
## perf/7-optimizacion...origin/perf/7-optimizacion
M  .gitattributes
M  docs/bitacora/lab7-ia.md
A  docs/bitacora/lab7/evidencia/casos/20261212T172438Z_C07_provocar.txt
A  docs/bitacora/lab7/evidencia/casos/20261212T172535Z_C07_entender.txt
A  docs/bitacora/lab7/evidencia/casos/20261212T172618Z_C07_diagnosticar.txt
A  docs/bitacora/lab7/evidencia/casos/20261212T172830Z_C07_solucionar.txt
A  docs/bitacora/lab7/evidencia/casos/20261212T173150Z_C07_validar.txt
A  docs/bitacora/lab7/evidencia/casos/20261212T173154Z_C07_observar.txt
A  docs/bitacora/lab7/evidencia/casos/20261213T112711Z_C08_provocar.txt
A  docs/bitacora/lab7/evidencia/casos/20261213T112804Z_C08_entender.txt
A  docs/bitacora/lab7/evidencia/casos/20261213T113506Z_C08_diagnosticar.txt
A  docs/bitacora/lab7/evidencia/casos/20261213T114349Z_C08_solucionar.txt
A  docs/bitacora/lab7/evidencia/casos/20261213T114443Z_C08_validar.txt
A  docs/bitacora/lab7/evidencia/casos/20261213T114658Z_C08_observar.txt
A  docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
 .gitattributes                                                   |   3 +
 docs/bitacora/lab7-ia.md                                         | 883 +++++++++++++++++++++++++++++
 .../lab7/evidencia/casos/20261212T172438Z_C07_provocar.txt       |  14 +
 .../lab7/evidencia/casos/20261212T172535Z_C07_entender.txt       |  42 ++
 .../lab7/evidencia/casos/20261212T172618Z_C07_diagnosticar.txt   |  65 +++
 .../lab7/evidencia/casos/20261212T172830Z_C07_solucionar.txt     |  49 ++
 .../lab7/evidencia/casos/20261212T173150Z_C07_validar.txt        |  14 +
 .../lab7/evidencia/casos/20261212T173154Z_C07_observar.txt       |  56 ++
 .../lab7/evidencia/casos/20261213T112711Z_C08_provocar.txt       |  17 +
 .../lab7/evidencia/casos/20261213T112804Z_C08_entender.txt       |  38 ++
 .../lab7/evidencia/casos/20261213T113506Z_C08_diagnosticar.txt   |  23 +
 .../lab7/evidencia/casos/20261213T114349Z_C08_solucionar.txt     |  57 ++
 .../lab7/evidencia/casos/20261213T114443Z_C08_validar.txt        |  14 +
 .../lab7/evidencia/casos/20261213T114658Z_C08_observar.txt       |  26 +
 .../evidencia/casos/C08_diagnostico_complementario_20261213.txt  | 676 ++++++++++++++++++++++
 15 files changed, 1977 insertions(+)
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

Regla incorporada en .gitattributes:

```text
# Preserve original C08 evidence bytes and SHA-256
docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt -text
```

Comandos de corrección y verificación:

```bash
git add .gitattributes

git add --renormalize -- docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt

git check-attr text -- docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt

sha256sum docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt

git show :docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt | sha256sum
```

- **Dónde lo usé (parte, script o pregunta):** Parte D del Laboratorio 7.

- **Propósito (para qué lo necesitaba):** Preservar la integridad del archivo de evidencia, evitando que la normalización de saltos de línea de Git alterase su contenido binario y su huella SHA-256.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Permitir la comprensión de como Git puede modificar la representación de los saltos de línea de un archivo al incorporarlo al área de preparación. Mediante una excepción específica en .gitattributes, se ha podido evitar esa conversión y se ha comprobado, utilizando SHA-256, que el archivo original y el contenido preparado para el commit son idénticos.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Archivo cuya integridad se ha verificado: docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt

Configuración incorporada: .gitattributes

SHA-256 coincidente entre el archivo local y el índice de Git: d2930967bbaf52e8224fd5f016d397bc3e00d9354d676856450adc27ce1a91ed

Las salidas de comprobación se conservan en los prompts anteriores. No se generó un spool independiente del kit.

Intervención complementaria de control documental, sin modificaciones en Oracle ni en los scripts del caso.

## Entrada 22 — C12: Provocar y entender

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

Primer prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C12 provocar
== Caso C12 ★ · Tras la carga nocturna el plan se equivoca (estadísticas obsoletas e histograma)
>> 6.4/C12_estadisticas-obsoletas/provocar.sql  ->  salidas/C12_provocar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF SERVEROUTPUT OFF

PL/SQL procedure successfully completed.

Table created.

100 rows created.

Commit complete.

PL/SQL procedure successfully completed.

== La carga nocturna: 200 000 líneas de carrito más (sin recoger estadísticas al final) ==

200000 rows created.

Commit complete.

== A primera hora: el informe de conversión ==
(la herramienta de informes abre su sesión con optimizer_adaptive_plans = FALSE, como pide su proveedor)

Session altered.

RESULTADO
--------------------------------------------------------------------------------------------------------------
Informe ejecutado en 124 ms con 212328 lecturas lógicas

1 row selected.

   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T115900Z_C12_provocar.txt
```

Segundo prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C12 entender
== Caso C12 ★ · Tras la carga nocturna el plan se equivoca (estadísticas obsoletas e histograma)
>> 6.4/C12_estadisticas-obsoletas/entender.sql  ->  salidas/C12_entender.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF

FUENTE                                FILAS LAST_ANALYZED
-------------------------------- ---------- -------------------
CARRITO según las estadísticas          100 2026-12-13 11:59:00
CARRITO de verdad                    200100

2 rows selected.

-- Lectura: el optimizador decide con lo que CREE que hay. 100 filas frente a 200 100: un error de 2 000 veces.
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T120348Z_C12_entender.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C12.

- **Propósito (para qué lo necesitaba):** Comprender las consecuencias de una carga masiva sin actualización posterior de estadísticas, cuantificar el error de cardinalidad y establecer las métricas iniciales del informe de conversión.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Permitir la comprensión de como confirmar una transacción no implica actualizar las estadísticas del optimizador. Después de incorporar 200.000 registros, las estadísticas siguen indicando 100 filas, cuando realmente existen 200.100. Esta discrepancia de 2.001 veces puede provocar una elección inadecuada del plan de ejecución. He registrado como métricas iniciales 124 ms y 212.328 lecturas lógicas.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T115900Z_C12_provocar.txt
docs/bitacora/lab7/evidencia/casos/20261213T120348Z_C12_entender.txt

## Entrada 23 — C12: Diagnosticar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C12 diagnosticar
== Caso C12 ★ · Tras la carga nocturna el plan se equivoca (estadísticas obsoletas e histograma)
>> 6.4/C12_estadisticas-obsoletas/diagnosticar.sql  ->  salidas/C12_diagnosticar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF SERVEROUTPUT OFF LINESIZE 170
== 1 · El plan real del informe ==

PLAN_TABLE_OUTPUT
------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  ffmscb8dkfswk, child number 0
-------------------------------------
SELECT /*+ GATHER_PLAN_STATISTICS t6_c12_antes */ COUNT(*),
SUM(p.importe)   FROM t6.carrito k JOIN t6.pedido p ON p.id_pedido =
k.id_pedido

Plan hash value: 3942147839

-----------------------------------------------------------------------------------------------------------------
| Id  | Operation                     | Name         | Starts | E-Rows | A-Rows |   A-Time   | Buffers | Reads  |
-----------------------------------------------------------------------------------------------------------------
|   0 | SELECT STATEMENT              |              |      1 |        |      1 |00:00:00.12 |     212K|   1233 |
|   1 |  SORT AGGREGATE               |              |      1 |      1 |      1 |00:00:00.12 |     212K|   1233 |
|   2 |   NESTED LOOPS                |              |      1 |    100 |    200K|00:00:00.13 |     212K|   1233 |
|   3 |    NESTED LOOPS               |              |      1 |    100 |    200K|00:00:00.07 |   12204 |    430 |
|   4 |     TABLE ACCESS FULL         | CARRITO      |      1 |    100 |    200K|00:00:00.01 |     690 |      0 |
|*  5 |     INDEX UNIQUE SCAN         | PK_T6_PEDIDO |    200K|      1 |    200K|00:00:00.04 |   11514 |    430 |
|   6 |    TABLE ACCESS BY INDEX ROWID| PEDIDO       |    200K|      1 |    200K|00:00:00.04 |     200K|    803 |
-----------------------------------------------------------------------------------------------------------------

Predicate Information (identified by operation id):
---------------------------------------------------

   5 - access("P"."ID_PEDIDO"="K"."ID_PEDIDO")

25 rows selected.

== 2 · ¿Están obsoletas? Cambios desde la última recogida y la marca STALE ==

PL/SQL procedure successfully completed.

   INSERTS    UPDATES    DELETES
---------- ---------- ----------
    200000          0          0

1 row selected.

  NUM_ROWS LAST_ANALYZED       STALE STATT
---------- ------------------- ----- -----
       100 2026-12-13 11:59:00 YES

1 row selected.

-- Lectura: E-Rows 100 en CARRITO y A-Rows 200 100. Con 100 filas, bucles anidados por la PK de PEDIDO es lo
-- lógico; con 200 100, son 200 100 visitas al índice y a la tabla. STALE = YES: la causa está confirmada.
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T120750Z_C12_diagnosticar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C12.

- **Propósito (para qué lo necesitaba):** Interpretar el plan real del informe, localizar el origen de la desviación de cardinalidad, comprender la elección de NESTED LOOPS y confirmar la obsolescencia de las estadísticas mediante el diccionario de datos.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Poder identificar que el error comienza en la operación ID 4 del plan, donde Oracle estima 100 filas frente a las 200.100 reales. Esta subestimación provoca la elección de bucles anidados, multiplicando las búsquedas sobre PEDIDO. La marca STALE = YES y las 200.000 inserciones registradas confirman que el problema tiene su origen en unas estadísticas obsoletas y no en un índice defectuoso.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T120750Z_C12_diagnosticar.txt

## Entrada 24 — C12: Comprobación manual de estadísticas

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ t6 estad CARRITO
== 1 · Estadísticas de la tabla T6.CARRITO ==

TABLE_NAME           NUM_ROWS     BLOCKS AVG_ROW_LEN LAST_ANALYZED       STALE LOCKED
------------------ ---------- ---------- ----------- ------------------- ----- ------
CARRITO                   100          5          16 2026-12-13 11:59:00 YES
== 2 · Cambios desde la última recogida (DBA_TAB_MODIFICATIONS; obsoleta si pasan del 10 %) ==

   INSERTS    UPDATES    DELETES TRU PCT_CAMBIO
---------- ---------- ---------- --- ----------
    200000          0          0 NO      200000
== 3 · Columnas: lo que sabe el optimizador de cada una ==

COLUMN_NAME                    NUM_DISTINCT  NUM_NULLS   DENSITY    BUCKETS HISTOGRAM       LAST_ANALYZED
------------------------------ ------------ ---------- --------- ---------- --------------- -------------------
ID_CLIENTE                              100          0  0.010000          1 NONE            2026-12-13 11:59:00
ID_PEDIDO                               100          0  0.010000          1 NONE            2026-12-13 11:59:00
TS                                        1          0  1.000000          1 NONE            2026-12-13 11:59:00
== 4 · Extensiones (grupos de columnas y expresiones) ==
== 5 · Estadísticas PENDIENTES (recogidas con PUBLISH = FALSE, aún sin publicar) ==
== 6 · Historial: versiones anteriores que se pueden restaurar ==

CUANDO
-------------------
2026-12-13 11:59:00
== 7 · Preferencias que usará la próxima recogida ==

PREFERENCIA
-------------
VALOR
----------------------------------------------------------------------------------------------------------------------------------
PUBLISH
TRUE

METHOD_OPT
FOR ALL COLUMNS SIZE AUTO

STALE_PERCENT
10
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C12.

- **Propósito (para qué lo necesitaba):** Interpretar las estadísticas de CARRITO, comprobar el porcentaje de modificaciones y el umbral de obsolescencia, y comprender las preferencias de recopilación y publicación de estadísticas.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** La herramienta t6 estad permite comprobar las estadísticas de la tabla CARRITO. Se he confirmado que las 200.000 inserciones representan un porcentaje de cambios del 200.000 %, superando ampliamente el umbral de obsolescencia del 10 %. También se ha comprendido la información estadística de las columnas, la densidad y las preferencias de recopilación y publicación.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

La salida de la comprobación manual se conserva íntegramente en el prompt anterior.


Evidencia oficial relacionada: docs/bitacora/lab7/evidencia/casos/20261213T120750Z_C12_diagnosticar.txt

Evidencia independiente generada por t6 estad:

docs/bitacora/lab7/evidencia/herramientas/20261213T121144Z_t6-estad.txt

## Entrada 25 — C12: Solucionar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C12 solucionar
== Caso C12 ★ · Tras la carga nocturna el plan se equivoca (estadísticas obsoletas e histograma)
>> 6.4/C12_estadisticas-obsoletas/solucionar.sql  ->  salidas/C12_solucionar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET SERVEROUTPUT OFF LINESIZE 170
SYS@FREE> ALTER SESSION SET optimizer_adaptive_plans = FALSE;

Session altered.

SYS@FREE> EXEC DBMS_STATS.GATHER_TABLE_STATS('T6', 'CARRITO', no_invalidate => FALSE)

PL/SQL procedure successfully completed.

SYS@FREE> SET TERMOUT OFF
SYS@FREE> SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(format => 'ALLSTATS LAST -NOTE'));

PLAN_TABLE_OUTPUT
------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  57xsqy8rxj098, child number 0
-------------------------------------
SELECT /*+ GATHER_PLAN_STATISTICS t6_c12_despues */ COUNT(*),
SUM(p.importe)   FROM t6.carrito k JOIN t6.pedido p ON p.id_pedido =
k.id_pedido

Plan hash value: 582079594

-----------------------------------------------------------------------------------------------------------------------------
| Id  | Operation           | Name    | Starts | E-Rows | A-Rows |   A-Time   | Buffers | Reads  |  OMem |  1Mem | Used-Mem |
-----------------------------------------------------------------------------------------------------------------------------
|   0 | SELECT STATEMENT    |         |      1 |        |      1 |00:00:00.14 |    5907 |   3322 |       |       |          |
|   1 |  SORT AGGREGATE     |         |      1 |      1 |      1 |00:00:00.14 |    5907 |   3322 |       |       |          |
|*  2 |   HASH JOIN         |         |      1 |    200K|    200K|00:00:00.14 |    5907 |   3322 |    55M|  9892K|   55M (0)|
|   3 |    TABLE ACCESS FULL| PEDIDO  |      1 |   1000K|   1000K|00:00:00.06 |    5227 |   3322 |       |       |          |
|   4 |    TABLE ACCESS FULL| CARRITO |      1 |    200K|    200K|00:00:00.01 |     680 |      0 |       |       |          |
-----------------------------------------------------------------------------------------------------------------------------

Predicate Information (identified by operation id):
---------------------------------------------------

   2 - access("P"."ID_PEDIDO"="K"."ID_PEDIDO")

23 rows selected.

SYS@FREE> EXIT
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T122112Z_C12_solucionar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C12.

- **Propósito (para qué lo necesitaba):** Interpretar el cambio del método de unión tras actualizar las estadísticas, cuantificar la reducción de lecturas lógicas y comprender las diferencias entre trabajo lógico, lecturas físicas y tiempo de ejecución.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Se ha comprobado como la actualización exclusiva de las estadísticas de CARRITO permite al optimizador seleccionar un HASH JOIN en lugar de NESTED LOOPS. Las lecturas lógicas se reducen de 212.328 a 5.907, lo que supone una disminución del 97,22 %. También se ha podido comprender que una reducción del trabajo lógico no implica necesariamente una disminución inmediata del tiempo de ejecución, puesto que intervienen otros factores como las lecturas físicas y el consumo de memoria.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T122112Z_C12_solucionar.txt

## Entrada 26 — C12: Validar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C12 validar
== Caso C12 ★ · Tras la carga nocturna el plan se equivoca (estadísticas obsoletas e histograma)
>> 6.4/C12_estadisticas-obsoletas/validar.sql  ->  salidas/C12_validar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF FEEDBACK OFF

RESULTADO
--------------------------------------------------------------------------------------------------------------
OK    Estadísticas de CARRITO al día: 200100 filas (reales 200100), STALE = NO
OK    Lecturas lógicas del informe: 5907 frente a 212328
OK    El informe usa ahora HASH JOIN
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T122324Z_C12_validar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C12.

- **Propósito (para qué lo necesitaba):** Interpretar las comprobaciones oficiales, verificar la corrección de las estadísticas obsoletas y comprender la relación entre la causa diagnosticada, el método de unión y las lecturas lógicas.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Permitir la comprobación de como la actualización de las estadísticas ha corregido la discrepancia entre las filas registradas y las reales. El cambio de NESTED LOOPS a HASH JOIN ha permitido reducir las lecturas lógicas en un 97,22 %. He comprendido la importancia de validar tanto la corrección de la causa raíz como sus efectos sobre el plan de ejecución y el consumo de recursos.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T122324Z_C12_validar.txt

## Entrada 27 — C12: Observar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C12 observar
== Caso C12 ★ · Tras la carga nocturna el plan se equivoca (estadísticas obsoletas e histograma)
>> 6.4/C12_estadisticas-obsoletas/observar.sql  ->  salidas/C12_observar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF

CLIENT_NAME                      STATUS     WINDOW_GROUP
-------------------------------- ---------- ----------------
auto optimizer stats collection  ENABLED    ORA$AT_WGRP_OS

1 row selected.

WINDOW_NAME
--------------------------------------------------------------------------------------------------------------------------------
NEXT_START_DATE   DURATION
----------------- --------------
SUNDAY_WINDOW
2026-12-13 06:00  +000 20:00:00

MONDAY_WINDOW
2026-12-14 22:00  +000 04:00:00

2 rows selected.

PREFERENCE_NAME        PREFERENCE_VALUE
---------------------- ------------------------------
STALE_PERCENT          10

1 row selected.

== Lo que debes retener ==
1. La tarea automática recoge en la ventana de mantenimiento (de noche): una carga a las 3:00 llega tarde.
2. El proceso que CARGA es el que recoge al terminar (GATHER_TABLE_STATS en el propio job): runbook RB-2.
3. Se diagnostica con pruebas, no con fe: STALE_STATS, DBA_TAB_MODIFICATIONS y E-Rows frente a A-Rows.
4. Tablas de trabajo que se vacían y se llenan: estadísticas representativas BLOQUEADAS (LOCK_TABLE_STATS), caso C13.
5. Variante: con optimizer_adaptive_plans = TRUE (el valor por defecto) el plan empieza en NESTED LOOPS y cambia a HASH
JOIN a mitad de la ejecución (caso C11). Eso tapa el síntoma del join, pero la estimación sigue equivocada: E-Rows 100.
Para recoger con red (pendientes, publicar, restaurar), el caso C13.
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T123029Z_C12_observar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C12.

- **Propósito (para qué lo necesitaba):** Comprender el funcionamiento de la recopilación automática de estadísticas, interpretar las ventanas de mantenimiento y determinar cuándo conviene actualizar las estadísticas después de una carga.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Poder comprobar que la tarea automática de recopilación de estadísticas está habilitada, pero depende de las ventanas de mantenimiento. He comprendido que el proceso responsable de una carga masiva debe incorporar la actualización de estadísticas al finalizar, antes de ejecutar los informes dependientes. También se ha podido distinguir entre corregir unas estadísticas obsoletas y mitigar sus consecuencias mediante planes adaptativos.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T123029Z_C12_observar.txt

## Entrada 28 — C13: Provocar y entender

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

Primer prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C13 provocar
== Caso C13 ★ · Cambiar estadísticas con red: pendientes, publicar, restaurar y bloquear
>> 6.4/C13_ciclo-estadisticas/provocar.sql  ->  salidas/C13_provocar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF

PL/SQL procedure successfully completed.

Table created.

SYS@FREE> UPDATE t6.pedido SET estado = 'E' WHERE id_pedido IN (SELECT id_pedido FROM t6.c13_cambio);

135277 rows updated.

SYS@FREE> COMMIT;

Commit complete.

SYS@FREE> EXIT
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T123327Z_C13_provocar.txt
```

Segundo prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C13 entender
== Caso C13 ★ · Cambiar estadísticas con red: pendientes, publicar, restaurar y bloquear
>> 6.4/C13_ciclo-estadisticas/entender.sql  ->  salidas/C13_entender.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF SERVEROUTPUT OFF

0 rows deleted.

Explained.

FUENTE         FILAS
--------- ----------
estimadas     250000
reales        185277

2 rows selected.

Rollback complete.

-- Lectura: sin histograma, el optimizador reparte las filas por igual entre los 4 estados (1/4 = 250 000).
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T123512Z_C13_entender.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C13.

- **Propósito (para qué lo necesitaba):** Comprender las consecuencias de una actualización masiva sobre la distribución de los valores, interpretar la estimación del optimizador en ausencia de histogramas y cuantificar la desviación respecto a la cardinalidad real.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Permitir comprender que una actualización masiva puede alterar la distribución de los valores sin modificar el número total de registros. En ausencia de un histograma, el optimizador presupone una distribución uniforme entre los cuatro estados, estimando 250.000 pedidos frente a los 185.277 reales. Produce una sobreestimación del 34,93 % y demuestra la importancia de conocer la distribución de los valores.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T123327Z_C13_provocar.txt
docs/bitacora/lab7/evidencia/casos/20261213T123512Z_C13_entender.txt

## Entrada 29 — C13: Diagnosticar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C13 diagnosticar
== Caso C13 ★ · Cambiar estadísticas con red: pendientes, publicar, restaurar y bloquear
>> 6.4/C13_ciclo-estadisticas/diagnosticar.sql  ->  salidas/C13_diagnosticar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF

PL/SQL procedure successfully completed.

  NUM_ROWS LAST_ANALYZED       STALE STATT
---------- ------------------- ----- -----
   1000000 2026-12-13 12:33:25 YES

1 row selected.

   INSERTS    UPDATES    DELETES
---------- ---------- ----------
         0     135277          0

1 row selected.

COLUMN_NAME      NUM_DISTINCT HISTOGRAM
---------------- ------------ ---------------
ESTADO                      4 NONE

1 row selected.

PREFERENCE_NAME        PREFERENCE_VALUE
---------------------- ------------------------------
PUBLISH                TRUE

1 row selected.

-- Lectura: STALE = YES y ESTADO sin histograma. Recoger ya es correcto... pero publicar a ciegas en hora punta
-- cambia los planes de TODA la aplicación a la vez. El runbook RB-2: pendientes → probar → publicar (→ restaurar).
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T124134Z_C13_diagnosticar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C13.

- **Propósito (para qué lo necesitaba):** Interpretar la obsolescencia de las estadísticas, confirmar la ausencia de histograma en ESTADO y comprender los riesgos asociados a la publicación directa de nuevas estadísticas en producción.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Poder comprobar que las 135.277 actualizaciones han provocado la obsolescencia de las estadísticas de PEDIDO, aunque su número total de filas permanece constante. La ausencia de histograma en ESTADO explica la estimación incorrecta de cardinalidad. También se ha comprendido que la preferencia PUBLISH = TRUE implica publicar directamente las nuevas estadísticas, por lo que resulta conveniente probarlas previamente para reducir el riesgo de regresiones.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T124134Z_C13_diagnosticar.txt

## Entrada 30 — C13: Comprobación manual de estadísticas

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ t6 estad PEDIDO
== 1 · Estadísticas de la tabla T6.PEDIDO ==

TABLE_NAME           NUM_ROWS     BLOCKS AVG_ROW_LEN LAST_ANALYZED       STALE LOCKED
------------------ ---------- ---------- ----------- ------------------- ----- ------
PEDIDO                1000000       5312          32 2026-12-13 12:33:25 YES
== 2 · Cambios desde la última recogida (DBA_TAB_MODIFICATIONS; obsoleta si pasan del 10 %) ==

   INSERTS    UPDATES    DELETES TRU PCT_CAMBIO
---------- ---------- ---------- --- ----------
         0     135277          0 NO        13.5
== 3 · Columnas: lo que sabe el optimizador de cada una ==

COLUMN_NAME                    NUM_DISTINCT  NUM_NULLS   DENSITY    BUCKETS HISTOGRAM       LAST_ANALYZED
------------------------------ ------------ ---------- --------- ---------- --------------- -------------------
CANAL                                     3          0  0.333333          1 NONE            2026-12-13 12:33:25
CODIGO_POSTAL                         11000          0  0.000091          1 NONE            2026-12-13 12:33:25
ESTADO                                    4          0  0.250000          1 NONE            2026-12-13 12:33:25
FECHA_PEDIDO                         999424          0  0.000001          1 NONE            2026-12-13 12:33:25
ID_CLIENTE                           100816          0  0.000010          1 NONE            2026-12-13 12:33:25
ID_PEDIDO                           1000000          0  0.000001          1 NONE            2026-12-13 12:33:25
IMPORTE                               49908          0  0.000020          1 NONE            2026-12-13 12:33:25
== 4 · Extensiones (grupos de columnas y expresiones) ==
== 5 · Estadísticas PENDIENTES (recogidas con PUBLISH = FALSE, aún sin publicar) ==
== 6 · Historial: versiones anteriores que se pueden restaurar ==

CUANDO
-------------------
2026-12-13 12:33:26
2026-12-12 15:53:11
== 7 · Preferencias que usará la próxima recogida ==

PREFERENCIA
-------------
VALOR
----------------------------------------------------------------------------------------------------------------------------------
PUBLISH
TRUE

METHOD_OPT
FOR ALL COLUMNS SIZE 1

STALE_PERCENT
10
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C13.

- **Propósito (para qué lo necesitaba):** Interpretar las estadísticas de PEDIDO antes de intervenir, comprobar el umbral de obsolescencia, comprender las preferencias de recopilación y publicación, y conocer el historial de estadísticas.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Se ha podido comprobar como las 135.277 actualizaciones representan un 13,53 % de modificaciones sobre PEDIDO, superando el umbral de obsolescencia del 10 %. He identificado que la preferencia METHOD_OPT establece SIZE 1, por lo que la recopilación ordinaria no crea histogramas. También se ha comprobado que no existen estadísticas pendientes y que hay dos entradas en el historial, comprendiendo su utilidad como mecanismo de recuperación ante posibles regresiones.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencia oficial relacionada: docs/bitacora/lab7/evidencia/casos/20261213T124134Z_C13_diagnosticar.txt

Evidencia independiente generada por t6 estad:

docs/bitacora/lab7/evidencia/herramientas/20261213T125624Z_t6-estad.txt

## Entrada 31 — C13: Solucionar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C13 solucionar
== Caso C13 ★ · Cambiar estadísticas con red: pendientes, publicar, restaurar y bloquear
>> 6.4/C13_ciclo-estadisticas/solucionar.sql  ->  salidas/C13_solucionar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET SERVEROUTPUT OFF
SYS@FREE> COLUMN tipo FORMAT A10
SYS@FREE> PROMPT == 1 · Recoger como PENDIENTES (PUBLISH = FALSE): nadie las usa todavía ==
== 1 · Recoger como PENDIENTES (PUBLISH = FALSE): nadie las usa todavía ==
SYS@FREE> EXEC DBMS_STATS.SET_TABLE_PREFS('T6', 'PEDIDO', 'PUBLISH', 'FALSE')

PL/SQL procedure successfully completed.

SYS@FREE> EXEC DBMS_STATS.GATHER_TABLE_STATS('T6', 'PEDIDO', method_opt => 'FOR ALL COLUMNS SIZE 1 FOR COLUMNS estado SIZE 254')

PL/SQL procedure successfully completed.

SYS@FREE> SELECT 'publicadas' AS tipo, num_rows, last_analyzed FROM dba_tab_statistics WHERE owner = 'T6' AND table_name = 'PEDIDO'
  2  UNION ALL
  3  SELECT 'pendientes', num_rows, last_analyzed FROM dba_tab_pending_stats WHERE owner = 'T6' AND table_name = 'PEDIDO' AND partition_name IS NULL;

TIPO         NUM_ROWS LAST_ANALYZED
---------- ---------- -------------------
publicadas    1000000 2026-12-13 12:33:25
pendientes    1000000 2026-12-13 13:03:47

2 rows selected.

SYS@FREE> PROMPT == 2 · Probarlas SOLO en esta sesión ==
== 2 · Probarlas SOLO en esta sesión ==
SYS@FREE> DELETE FROM plan_table;

0 rows deleted.

SYS@FREE> ALTER SESSION SET optimizer_use_pending_statistics = TRUE;

Session altered.

SYS@FREE> EXPLAIN PLAN FOR SELECT * FROM t6.pedido WHERE estado = 'E';

Explained.

SYS@FREE> SELECT cardinality AS estimadas_con_pendientes FROM plan_table WHERE id = 1;

ESTIMADAS_CON_PENDIENTES
------------------------
                  185277

1 row selected.

SYS@FREE> ALTER SESSION SET optimizer_use_pending_statistics = FALSE;

Session altered.

SYS@FREE> ROLLBACK;

Rollback complete.

SYS@FREE> PROMPT == 3 · La prueba es buena: publicar, y la preferencia vuelve a TRUE ==
== 3 · La prueba es buena: publicar, y la preferencia vuelve a TRUE ==
SYS@FREE> EXEC DBMS_STATS.PUBLISH_PENDING_STATS('T6', 'PEDIDO')

PL/SQL procedure successfully completed.

SYS@FREE> EXEC DBMS_STATS.SET_TABLE_PREFS('T6', 'PEDIDO', 'PUBLISH', 'TRUE')

PL/SQL procedure successfully completed.

SYS@FREE> SELECT num_rows, last_analyzed, stale_stats FROM dba_tab_statistics WHERE owner = 'T6' AND table_name = 'PEDIDO';

  NUM_ROWS LAST_ANALYZED       STALE
---------- ------------------- -----
   1000000 2026-12-13 13:03:47 NO

1 row selected.

SYS@FREE> EXIT
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T130350Z_C13_solucionar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación. Las instrucciones SQL ejecutadas pertenecen al script oficial del profesor.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C13.

- **Propósito (para qué lo necesitaba):** Comprender el ciclo de recopilación, prueba y publicación de estadísticas pendientes, interpretar la mejora de cardinalidad y conocer las ventajas de una intervención controlada mediante RB-2.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Permitir la comprensión de cómo recopilar estadísticas pendientes sin afectar inmediatamente a las sesiones ordinarias. Mediante OPTIMIZER_USE_PENDING_STATISTICS se ha probado las nuevas estadísticas en una sesión aislada, obteniendo una estimación de 185.277 pedidos frente a los 250.000 anteriores. Al coincidir la estimación con la cardinalidad real, se han publicado las estadísticas y restablecido la preferencia PUBLISH = TRUE. Este procedimiento permite reducir el riesgo de regresiones derivadas de la publicación directa.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T123512Z_C13_entender.txt
docs/bitacora/lab7/evidencia/casos/20261213T124134Z_C13_diagnosticar.txt
docs/bitacora/lab7/evidencia/casos/20261213T130350Z_C13_solucionar.txt

## Entrada 32 — C13: Validar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C13 validar
== Caso C13 ★ · Cambiar estadísticas con red: pendientes, publicar, restaurar y bloquear
>> 6.4/C13_ciclo-estadisticas/validar.sql  ->  salidas/C13_validar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF FEEDBACK OFF SERVEROUTPUT OFF

RESULTADO
--------------------------------------------------------------------------------------------------------------
OK    Estimación de pedidos E: 185277 (reales 185277)
OK    ESTADO tiene histograma FREQUENCY
OK    No quedan estadísticas pendientes sin publicar
OK    La preferencia PUBLISH ha vuelto a TRUE
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T130614Z_C13_validar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C13.

- **Propósito (para qué lo necesitaba):** Interpretar las cuatro comprobaciones oficiales, comprender la utilidad del histograma de frecuencias y verificar que la publicación de estadísticas ha concluido correctamente.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Poder comprobar que la creación del histograma FREQUENCY ha permitido corregir completamente el error de estimación, pasando de 250.000 pedidos estimados a los 185.277 reales. También, comprender la importancia de comprobar que no quedan estadísticas pendientes y que la preferencia PUBLISH recupera su valor original, garantizando que el procedimiento de publicación ha concluido correctamente.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T130614Z_C13_validar.txt

## Entrada 33 — C13: Observar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C13 observar
== Caso C13 ★ · Cambiar estadísticas con red: pendientes, publicar, restaurar y bloquear
>> 6.4/C13_ciclo-estadisticas/observar.sql  ->  salidas/C13_observar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET SERVEROUTPUT OFF
SYS@FREE> COLUMN cuando FORMAT A19
SYS@FREE> PROMPT == 1 · El historial: cada recogida guarda la anterior (retención en días) ==
== 1 · El historial: cada recogida guarda la anterior (retención en días) ==
SYS@FREE> SELECT TO_CHAR(stats_update_time, 'YYYY-MM-DD HH24:MI:SS') AS cuando FROM dba_tab_stats_history
  2   WHERE owner = 'T6' AND table_name = 'PEDIDO' ORDER BY stats_update_time DESC FETCH FIRST 3 ROWS ONLY;

CUANDO
-------------------
2026-12-13 13:03:49
2026-12-13 12:33:26
2026-12-12 15:53:11

3 rows selected.

SYS@FREE> SELECT DBMS_STATS.GET_STATS_HISTORY_RETENTION AS dias_de_retencion FROM dual;

DIAS_DE_RETENCION
-----------------
               31

1 row selected.

SYS@FREE> PROMPT == 2 · Si la publicación hubiera empeorado algo: restaurar las de hace 1 minuto (sin histograma) ==
== 2 · Si la publicación hubiera empeorado algo: restaurar las de hace 1 minuto (sin histograma) ==
SYS@FREE> EXEC DBMS_STATS.RESTORE_TABLE_STATS('T6', 'PEDIDO', SYSTIMESTAMP - INTERVAL '60' SECOND, no_invalidate => FALSE)

PL/SQL procedure successfully completed.

SYS@FREE> SELECT column_name, histogram FROM dba_tab_col_statistics WHERE owner = 'T6' AND table_name = 'PEDIDO' AND column_name = 'ESTADO';

COLUMN_NAME      HISTOGRAM
---------------- ---------------
ESTADO           FREQUENCY

1 row selected.

SYS@FREE> PROMPT == 3 · Bloquear: una recogida posterior falla A PROPÓSITO con ORA-20005 (así se protege una tabla de trabajo) ==
== 3 · Bloquear: una recogida posterior falla A PROPÓSITO con ORA-20005 (así se protege una tabla de trabajo) ==
SYS@FREE> EXEC DBMS_STATS.LOCK_TABLE_STATS('T6', 'PEDIDO')

PL/SQL procedure successfully completed.

SYS@FREE> SELECT stattype_locked FROM dba_tab_statistics WHERE owner = 'T6' AND table_name = 'PEDIDO';

STATT
-----
ALL

1 row selected.

SYS@FREE> EXEC DBMS_STATS.GATHER_TABLE_STATS('T6', 'PEDIDO')
BEGIN DBMS_STATS.GATHER_TABLE_STATS('T6', 'PEDIDO'); END;

*
ERROR at line 1:
ORA-20005: object statistics are locked (stattype = ALL)
ORA-06512: at "SYS.DBMS_STATS", line 45301
ORA-06512: at "SYS.DBMS_STATS", line 44675
ORA-06512: at "SYS.DBMS_STATS", line 9279
ORA-06512: at "SYS.DBMS_STATS", line 10408
ORA-06512: at "SYS.DBMS_STATS", line 43815
ORA-06512: at "SYS.DBMS_STATS", line 44823
ORA-06512: at "SYS.DBMS_STATS", line 45282
ORA-06512: at line 1

SYS@FREE> EXEC DBMS_STATS.UNLOCK_TABLE_STATS('T6', 'PEDIDO')

PL/SQL procedure successfully completed.

SYS@FREE> PROMPT == 4 · Se devuelve PEDIDO a su estado inicial (para los demás casos) ==
== 4 · Se devuelve PEDIDO a su estado inicial (para los demás casos) ==
SYS@FREE> UPDATE t6.pedido SET estado = 'C' WHERE id_pedido IN (SELECT id_pedido FROM t6.c13_cambio);

135277 rows updated.

SYS@FREE> COMMIT;

Commit complete.

SYS@FREE> DROP TABLE t6.c13_cambio PURGE;

Table dropped.

SYS@FREE> EXEC DBMS_STATS.GATHER_TABLE_STATS('T6', 'PEDIDO', method_opt => 'FOR ALL COLUMNS SIZE 1', no_invalidate => FALSE)

PL/SQL procedure successfully completed.

SYS@FREE> SET ECHO OFF
== Lo que debes retener ==
1. Las estadísticas son configuración: se cambian con red (PUBLISH = FALSE, pendientes, prueba en sesión, publicar).
2. Siempre hay vuelta atrás: DBMS_STATS.RESTORE_TABLE_STATS a un instante (DBA_TAB_STATS_HISTORY).
3. LOCK_TABLE_STATS protege una tabla de trabajo de la tarea automática; ORA-20005 avisa a quien intente recoger.
Se recoge igualmente con force => TRUE (decisión consciente, no un truco).
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T130837Z_C13_observar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación. Las instrucciones SQL pertenecen al script oficial.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C13.

- **Propósito (para qué lo necesitaba):** Comprender el historial, la restauración y el bloqueo de estadísticas, interpretar el error intencionado ORA-20005 e investigar la discrepancia entre el histograma restaurado y el esperado.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Poder comprobar que Oracle conserva un historial de estadísticas con una retención de 31 días. La restauración se ha ejecutado correctamente, aunque el histograma ha permanecido como FREQUENCY, probablemente porque el instante seleccionado era posterior a su publicación. También, comprobar que el bloqueo ALL impide una recopilación ordinaria, produciendo el error esperado ORA-20005. Finalmente, el script ha desbloqueado las estadísticas y ejecutado las operaciones de limpieza previstas.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T130350Z_C13_solucionar.txt
docs/bitacora/lab7/evidencia/casos/20261213T130614Z_C13_validar.txt
docs/bitacora/lab7/evidencia/casos/20261213T130837Z_C13_observar.txt

## Entrada 34 — C13: Comprobación complementaria final

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ t6 estad PEDIDO
== 1 · Estadísticas de la tabla T6.PEDIDO ==

TABLE_NAME           NUM_ROWS     BLOCKS AVG_ROW_LEN LAST_ANALYZED       STALE LOCKED
------------------ ---------- ---------- ----------- ------------------- ----- ------
PEDIDO                1000000       5312          32 2026-12-13 13:08:36 NO
== 2 · Cambios desde la última recogida (DBA_TAB_MODIFICATIONS; obsoleta si pasan del 10 %) ==
== 3 · Columnas: lo que sabe el optimizador de cada una ==

COLUMN_NAME                    NUM_DISTINCT  NUM_NULLS   DENSITY    BUCKETS HISTOGRAM       LAST_ANALYZED
------------------------------ ------------ ---------- --------- ---------- --------------- -------------------
CANAL                                     3          0  0.333333          1 NONE            2026-12-13 13:08:36
CODIGO_POSTAL                         11000          0  0.000091          1 NONE            2026-12-13 13:08:36
ESTADO                                    4          0  0.250000          1 NONE            2026-12-13 13:08:36
FECHA_PEDIDO                         999424          0  0.000001          1 NONE            2026-12-13 13:08:36
ID_CLIENTE                           100816          0  0.000010          1 NONE            2026-12-13 13:08:36
ID_PEDIDO                           1000000          0  0.000001          1 NONE            2026-12-13 13:08:36
IMPORTE                               49908          0  0.000020          1 NONE            2026-12-13 13:08:36
== 4 · Extensiones (grupos de columnas y expresiones) ==
== 5 · Estadísticas PENDIENTES (recogidas con PUBLISH = FALSE, aún sin publicar) ==
== 6 · Historial: versiones anteriores que se pueden restaurar ==

CUANDO
-------------------
2026-12-13 13:08:37
2026-12-13 13:08:35
2026-12-13 13:08:35
2026-12-13 13:03:49
2026-12-13 12:33:26
== 7 · Preferencias que usará la próxima recogida ==

PREFERENCIA
-------------
VALOR
----------------------------------------------------------------------------------------------------------------------------------
PUBLISH
TRUE

METHOD_OPT
FOR ALL COLUMNS SIZE 1

STALE_PERCENT
10
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación. El comando t6 estad PEDIDO pertenece al kit del profesor.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C13.

- **Propósito (para qué lo necesitaba):** Verificar el estado final de PEDIDO después de la discrepancia observada durante la restauración de estadísticas y comprobar que la limpieza final permite continuar con los demás casos.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Comprobar como PEDIDO ha recuperado el estado operativo previsto, con un millón de filas registradas, estadísticas actualizadas, ausencia de histogramas y sin bloqueo ni estadísticas pendientes. Poder distinguir entre la restauración histórica, que mantuvo el histograma FREQUENCY, y la recopilación final con SIZE 1, que eliminó dicho histograma. Esta comprobación adicional permite continuar con los demás casos sin introducir nuevas modificaciones.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):** No aplica (consulta pedagógica). La salida de la comprobación complementaria se conserva íntegramente en el prompt anterior.
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/herramientas/20261213T131135Z_t6-estad.txt
docs/bitacora/lab7/evidencia/casos/20261213T130837Z_C13_observar.txt


## Entrada 35 — C14: Provocar y entender

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

Primer prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C14 provocar
== Caso C14 ★ · Un índice nuevo sin riesgo: invisible, probar, publicar y medir su coste
>> 6.4/C14_indice-invisible/provocar.sql  ->  salidas/C14_provocar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF SERVEROUTPUT OFF

PL/SQL procedure successfully completed.

System altered.

== El call center abre el panel 30 veces ==

PL/SQL procedure successfully completed.

RESULTADO
--------------------------------------------------------------------------------------------------------------
Panel abierto 30 veces: 10.8 ms y 5266 lecturas lógicas por apertura

1 row selected.

   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T131518Z_C14_provocar.txt
```

Segundo prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C14 entender
== Caso C14 ★ · Un índice nuevo sin riesgo: invisible, probar, publicar y medir su coste
>> 6.4/C14_indice-invisible/entender.sql  ->  salidas/C14_entender.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF

MEDIDA                                             VALOR
-------------------------------------------------- --------------------
Pedidos que muestra el panel                       2056
Pedidos que hay en la tabla                        1000000
Lecturas lógicas por apertura del panel            5266
Milisegundos por apertura                          10.8

4 rows selected.

-- Lectura: el panel enseña unos 2 000 pedidos (el 0,2 %) y para ello lee la tabla entera. 30 aperturas por hora son
-- 30 recorridos completos de un millón de filas. La petición del jefe del call center: «que vaya instantáneo».
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T131640Z_C14_entender.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C14.

- **Propósito (para qué lo necesitaba):** Interpretar las métricas iniciales del panel, calcular la selectividad de la consulta y comprender la conveniencia de estudiar un índice para reducir el trabajo lógico acumulado.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Calcular que los 2.056 pedidos mostrados por el panel representan únicamente el 0,2056 % del millón de pedidos almacenados. Cada apertura requiere 5.266 lecturas lógicas y 10,8 ms. Además, poder comprender que la elevada frecuencia de ejecución y la reducida proporción de filas seleccionadas justifican estudiar la incorporación de un índice mediante un procedimiento controlado.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T131518Z_C14_provocar.txt
docs/bitacora/lab7/evidencia/casos/20261213T131640Z_C14_entender.txt

## Entrada 36 — C14: Diagnosticar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C14 diagnosticar
== Caso C14 ★ · Un índice nuevo sin riesgo: invisible, probar, publicar y medir su coste
>> 6.4/C14_indice-invisible/diagnosticar.sql  ->  salidas/C14_diagnosticar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET LINESIZE 170
SYS@FREE> SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(
  2    (SELECT sql_id FROM v$sql WHERE sql_text LIKE 'SELECT /*+ t6_c14_panel */%' AND ROWNUM = 1), NULL, 'TYPICAL -NOTE -HINT_REPORT'));

PLAN_TABLE_OUTPUT
------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  8gvrjd4apd0mk, child number 0
-------------------------------------
SELECT /*+ t6_c14_panel */ COUNT(*), SUM(IMPORTE) FROM T6.PEDIDO WHERE
ESTADO = 'P' AND CANAL = 'T' AND FECHA_PEDIDO >= DATE '2026-01-01'

Plan hash value: 2571571058

-----------------------------------------------------------------------------
| Id  | Operation          | Name   | Rows  | Bytes | Cost (%CPU)| Time     |
-----------------------------------------------------------------------------
|   0 | SELECT STATEMENT   |        |       |       |  1449 (100)|          |
|   1 | SORT AGGREGATE     |        |     1 |    16 |            |          |
|* 2 |   TABLE ACCESS FULL| PEDIDO | 24810 |   387K|  1449   (1)| 00:00:01 |
-----------------------------------------------------------------------------

Predicate Information (identified by operation id):
---------------------------------------------------

   2 - filter(("FECHA_PEDIDO">=TIMESTAMP' 2026-01-01 00:00:00' AND
              "ESTADO"='P' AND "CANAL"='T'))

21 rows selected.

SYS@FREE> COLUMN index_name FORMAT A20
SYS@FREE> COLUMN columnas FORMAT A40
SYS@FREE> SELECT i.index_name, LISTAGG(c.column_name, ', ') WITHIN GROUP (ORDER BY c.column_position) AS columnas, i.distinct_keys
  2    FROM dba_indexes i JOIN dba_ind_columns c ON c.index_owner = i.owner AND c.index_name = i.index_name
  3   WHERE i.owner = 'T6' AND i.table_name = 'PEDIDO' GROUP BY i.index_name, i.distinct_keys ORDER BY 1;

INDEX_NAME           COLUMNAS                                 DISTINCT_KEYS
-------------------- ---------------------------------------- -------------
IX_T6_PED_CLIENTE    ID_CLIENTE                                      100816
IX_T6_PED_CP         CODIGO_POSTAL                                    11000
IX_T6_PED_ESTADO     ESTADO                                               4
IX_T6_PED_FECHA      FECHA_PEDIDO                                    999424
PK_T6_PEDIDO         ID_PEDIDO                                      1000000

5 rows selected.

SYS@FREE> COLUMN column_name FORMAT A14
SYS@FREE> SELECT column_name, num_distinct, histogram FROM dba_tab_col_statistics
  2   WHERE owner = 'T6' AND table_name = 'PEDIDO' AND column_name IN ('ESTADO', 'CANAL', 'FECHA_PEDIDO');

COLUMN_NAME    NUM_DISTINCT HISTOGRAM
-------------- ------------ ---------------
FECHA_PEDIDO         999424 NONE
ESTADO                    4 NONE
CANAL                     3 NONE

3 rows selected.

SYS@FREE> PROMPT -- Lectura: TABLE ACCESS FULL con los tres filtros. El índice de ESTADO existe, pero solo con 4 valores y sin
-- Lectura: TABLE ACCESS FULL con los tres filtros. El índice de ESTADO existe, pero solo con 4 valores y sin
SYS@FREE> PROMPT -- histograma el optimizador estima 250 000 filas en P y lo descarta. Ningún índice combina estado, canal y fecha.
-- histograma el optimizador estima 250 000 filas en P y lo descarta. Ningún índice combina estado, canal y fecha.
SYS@FREE> PROMPT -- Propuesta: un índice (estado, canal, fecha_pedido). Primero las igualdades, el rango al final.
-- Propuesta: un índice (estado, canal, fecha_pedido). Primero las igualdades, el rango al final.
SYS@FREE> PROMPT -- Fíjate también en E-Rows (unas 25 000) frente a las 2 056 reales: sin histograma, la estimación es una media.
-- Fíjate también en E-Rows (unas 25 000) frente a las 2 056 reales: sin histograma, la estimación es una media.
SYS@FREE> EXIT
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T132025Z_C14_diagnosticar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación. Las instrucciones SQL pertenecen al script oficial.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C14.

- **Propósito (para qué lo necesitaba):** Interpretar el plan de ejecución del panel, analizar el inventario de índices, cuantificar el error de estimación y comprender la elección del orden de columnas de un índice compuesto.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Comprobar que la consulta realiza un recorrido completo de PEDIDO para seleccionar únicamente 2.056 registros. El optimizador estima 24.810 filas y ninguno de los cinco índices existentes combina las tres columnas del filtro. He comprendido la conveniencia de crear un índice compuesto sobre ESTADO, CANAL y FECHA_PEDIDO, colocando primero las condiciones de igualdad y posteriormente la condición de rango. También, poder distinguir entre un índice compuesto y uno cubriente, puesto que la consulta necesita recuperar IMPORTE.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T131640Z_C14_entender.txt
docs/bitacora/lab7/evidencia/casos/20261213T132025Z_C14_diagnosticar.txt

## Entrada 37 — C14: Comprobación manual de índices

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ t6 indices PEDIDO
== 1 · Índices de T6.PEDIDO ==

INDEX_NAME           COLUMNAS                       STATUS     VISIBLE   LEAF_BLOCKS DISTINCT_KEYS CLUSTERING_FACTOR CF PARECE
-------------------- ------------------------------ ---------- --------- ----------- ------------- ----------------- ------------
IX_T6_PED_CLIENTE    ID_CLIENTE                     VALID      VISIBLE          2216        100816            999041 A FILAS
IX_T6_PED_CP         CODIGO_POSTAL                  VALID      VISIBLE          2370         11000            991398 A FILAS
IX_T6_PED_ESTADO     ESTADO                         VALID      VISIBLE          1814             4             10065 A BLOQUES
IX_T6_PED_FECHA      FECHA_PEDIDO                   VALID      VISIBLE          2653        999424              5220 A BLOQUES
PK_T6_PEDIDO         ID_PEDIDO                      VALID      VISIBLE          2088       1000000              5220 A BLOQUES
== 2 · Redundancia: índices cuyas columnas son el principio de otro índice ==
== 3 · Uso registrado (DBA_INDEX_USAGE) ==

INDEX_NAME              ACCESOS EJECUCIONES LAST_USED
-------------------- ---------- ----------- -------------------
PK_T6_PEDIDO               1785        1785 2026-12-12 16:28:05
== 4 · Selectividad de cada columna (1/distintos) ==

COLUMN_NAME      NUM_DISTINCT PCT_POR_VALOR HISTOGRAM
---------------- ------------ ------------- ---------------
ID_PEDIDO             1000000         .0001 NONE
FECHA_PEDIDO           999424         .0001 NONE
ID_CLIENTE             100816          .001 NONE
IMPORTE                 49908          .002 NONE
CODIGO_POSTAL           11000         .0091 NONE
ESTADO                      4            25 NONE
CANAL                       3       33.3333 NONE
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación. El comando t6 indices PEDIDO pertenece al kit del profesor.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C14.

- **Propósito (para qué lo necesitaba):** Interpretar el inventario de índices de PEDIDO, comprender el clustering factor, analizar la selectividad de las columnas y conocer los criterios de redundancia y uso de índices.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Comprobar que PEDIDO dispone de cinco índices válidos y visibles. He comprendido que el clustering factor permite valorar la relación entre el orden del índice y la distribución física de las filas. Los índices de CLIENTE y CÓDIGO_POSTAL presentan valores próximos al número de filas, mientras que los de FECHA_PEDIDO e ID_PEDIDO presentan valores próximos al número de bloques. También, poder analizar la selectividad de las columnas y la conveniencia de crear un índice compuesto que reúna las condiciones del panel.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

La salida de la comprobación manual se conserva íntegramente en el prompt anterior.

Evidencias relacionadas:

docs/bitacora/lab7/evidencia/herramientas/20261213T132244Z_t6-indices.txt
docs/bitacora/lab7/evidencia/casos/20261213T132025Z_C14_diagnosticar.txt


## Entrada 38 — C14: Solucionar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C14 solucionar
== Caso C14 ★ · Un índice nuevo sin riesgo: invisible, probar, publicar y medir su coste
>> 6.4/C14_indice-invisible/solucionar.sql  ->  salidas/C14_solucionar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET SERVEROUTPUT OFF LINESIZE 170
SYS@FREE> CREATE INDEX t6.ix_t6_c14_pend ON t6.pedido (estado, canal, fecha_pedido) INVISIBLE ONLINE TABLESPACE tbs_t6;

Index created.

SYS@FREE> SELECT index_name, visibility, status, leaf_blocks FROM dba_indexes WHERE owner = 'T6' AND index_name = 'IX_T6_C14_PEND';

INDEX_NAME           VISIBILIT STATUS     LEAF_BLOCKS
-------------------- --------- ---------- -----------
IX_T6_C14_PEND       INVISIBLE VALID             3206

1 row selected.

SYS@FREE> PROMPT == 1 · Invisible: el resto de sesiones (y esta) siguen igual ==
== 1 · Invisible: el resto de sesiones (y esta) siguen igual ==
SYS@FREE> EXPLAIN PLAN FOR SELECT COUNT(*), SUM(importe) FROM t6.pedido WHERE estado = 'P' AND canal = 'T' AND fecha_pedido >= DATE '2026-01-01';

Explained.

SYS@FREE> SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY(format => 'BASIC'));

PLAN_TABLE_OUTPUT
------------------------------------------------------------------------------------------------------------------------------------------------------
Plan hash value: 2571571058

-------------------------------------
| Id  | Operation          | Name   |
-------------------------------------
|   0 | SELECT STATEMENT   |        |
|   1 | SORT AGGREGATE     |        |
|   2 |   TABLE ACCESS FULL| PEDIDO |
-------------------------------------

9 rows selected.

SYS@FREE> PROMPT == 2 · Solo esta sesión lo ve: lo probamos con la consulta real ==
== 2 · Solo esta sesión lo ve: lo probamos con la consulta real ==
SYS@FREE> ALTER SESSION SET optimizer_use_invisible_indexes = TRUE;

Session altered.

SYS@FREE> SET TERMOUT OFF
SYS@FREE> SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(format => 'ALLSTATS LAST -NOTE'));

PLAN_TABLE_OUTPUT
------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  b1sf43g3jknnf, child number 0
-------------------------------------
SELECT /*+ GATHER_PLAN_STATISTICS t6_c14_prueba */ COUNT(*),
SUM(importe) FROM t6.pedido  WHERE estado = 'P' AND canal = 'T' AND
fecha_pedido >= DATE '2026-01-01'

Plan hash value: 2691093566

--------------------------------------------------------------------------------------------------------------------------
| Id  | Operation                            | Name           | Starts | E-Rows | A-Rows |   A-Time   | Buffers | Reads  |
--------------------------------------------------------------------------------------------------------------------------
|   0 | SELECT STATEMENT                     |                |      1 |        |      1 |00:00:00.01 |     116 |     10 |
|   1 |  SORT AGGREGATE                      |                |      1 |      1 |      1 |00:00:00.01 |     116 |     10 |
|   2 |   TABLE ACCESS BY INDEX ROWID BATCHED| PEDIDO         |      1 |  24810 |   2056 |00:00:00.01 |     116 |     10 |
|*  3 |    INDEX RANGE SCAN                  | IX_T6_C14_PEND |      1 |  24810 |   2056 |00:00:00.01 |      10 |     10 |
--------------------------------------------------------------------------------------------------------------------------

Predicate Information (identified by operation id):
---------------------------------------------------

   3 - access("ESTADO"='P' AND "CANAL"='T' AND "FECHA_PEDIDO">=TIMESTAMP' 2026-01-01 00:00:00')

22 rows selected.

SYS@FREE> ALTER SESSION SET optimizer_use_invisible_indexes = FALSE;

Session altered.

SYS@FREE> PROMPT == 3 · La prueba convence: se publica para todos ==
== 3 · La prueba convence: se publica para todos ==
SYS@FREE> ALTER INDEX t6.ix_t6_c14_pend VISIBLE;

Index altered.

SYS@FREE> SET ECHO OFF

PL/SQL procedure successfully completed.

RESULTADO
--------------------------------------------------------------------------------------------------------------
Panel con el índice: .19 ms y 118 lecturas lógicas por apertura

1 row selected.

   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T133932Z_C14_solucionar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación. Las instrucciones SQL pertenecen al script oficial.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C14.

- **Propósito (para qué lo necesitaba):** Comprender el procedimiento de creación, prueba y publicación de un índice invisible, interpretar el cambio del plan de ejecución y cuantificar la reducción de lecturas lógicas y del tiempo por apertura del panel.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Comprobar que es posible crear un índice invisible y probarlo en una sesión aislada antes de hacerlo visible. El nuevo índice compuesto sobre ESTADO, CANAL y FECHA_PEDIDO sustituye el recorrido completo por un INDEX RANGE SCAN seguido de un acceso a la tabla mediante ROWID. Tras publicar el índice, las lecturas lógicas disminuyen de 5.266 a 118 y el tiempo por apertura pasa de 10,8 a 0,19 ms. También, poder comprobar que la mejora del camino de acceso no implica necesariamente corregir el error de estimación de cardinalidad.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T131518Z_C14_provocar.txt
docs/bitacora/lab7/evidencia/casos/20261213T131640Z_C14_entender.txt
docs/bitacora/lab7/evidencia/casos/20261213T132025Z_C14_diagnosticar.txt
docs/bitacora/lab7/evidencia/casos/20261213T133932Z_C14_solucionar.txt

## Entrada 39 — C14: Validar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C14 validar
== Caso C14 ★ · Un índice nuevo sin riesgo: invisible, probar, publicar y medir su coste
>> 6.4/C14_indice-invisible/validar.sql  ->  salidas/C14_validar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF FEEDBACK OFF

RESULTADO
--------------------------------------------------------------------------------------------------------------
OK    El índice IX_T6_C14_PEND existe, VISIBLE y VALID
OK    El panel publicado usa el índice nuevo
OK    Lecturas lógicas por apertura: 118 frente a 5266
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T134244Z_C14_validar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C14.

- **Propósito (para qué lo necesitaba):** Interpretar las comprobaciones oficiales, verificar la utilización del índice por parte de la aplicación y comprender la importancia de validar una intervención después de publicarla.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Comprobar que el nuevo índice se encuentra visible y válido, y que la consulta de la aplicación lo utiliza correctamente. La reducción de las lecturas lógicas de 5.266 a 118 por apertura acredita una mejora del 97,76 %. Poder comprender la importancia de validar el comportamiento de la aplicación después de publicar un índice, y no limitarse a comprobar su funcionamiento en una sesión de pruebas.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T134244Z_C14_validar.txt

## Entrada 40 — C14: Observar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**
```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C14 observar
== Caso C14 ★ · Un índice nuevo sin riesgo: invisible, probar, publicar y medir su coste
>> 6.4/C14_indice-invisible/observar.sql  ->  salidas/C14_observar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF SERVEROUTPUT ON
Redo de cambiar el canal de 20 000 pedidos: sin mantener el índice 9008 KB · índice INVISIBLE 10403 KB · índice VISIBLE 10403 KB

PL/SQL procedure successfully completed.

INDEX_NAME           VISIBILIT STATUS
-------------------- --------- ----------
IX_T6_C14_PEND       VISIBLE   VALID

1 row selected.

== Lo que debes retener ==
1. INVISIBLE cuesta lo mismo que VISIBLE al escribir: el optimizador no lo usa, pero cada DML lo mantiene (caso C15).
2. La prueba se hace con optimizer_use_invisible_indexes = TRUE en UNA sesión: nadie más cambia de plan.
3. Marcha atrás inmediata y sin reconstruir: ALTER INDEX ... INVISIBLE. Borrar es la última decisión.
4. Orden de columnas: primero las de igualdad (estado, canal) y después la de rango (fecha_pedido).
5. Variante de examen: un índice que se va a borrar se pone antes INVISIBLE una semana y se vigila DBA_INDEX_USAGE
(t6 indices PEDIDO). Runbook RB-3.
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T134942Z_C14_observar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte E del Laboratorio 7. Caso C14.

- **Propósito (para qué lo necesitaba):** Interpretar el coste de mantenimiento del índice, comparar el redo generado en sus diferentes estados y comprender el equilibrio entre la optimización de las lecturas y el coste de las escrituras.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Poder comprobar experimentalmente que un índice invisible y uno visible generan el mismo volumen de redo al modificar el canal de 20.000 pedidos: 10.403 KB frente a los 9.008 KB obtenidos sin mantener el nuevo índice. Esto supone un incremento del 15,49 %. Además, poder comprender que la invisibilidad afecta a la consideración del índice por el optimizador, pero no a su mantenimiento, y que una optimización debe valorar tanto los beneficios en lectura como los costes adicionales de escritura.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**
Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T133932Z_C14_solucionar.txt
docs/bitacora/lab7/evidencia/casos/20261213T134244Z_C14_validar.txt
docs/bitacora/lab7/evidencia/casos/20261213T134942Z_C14_observar.txt
