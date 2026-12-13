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
- **Prompt (literal, copiado tal cual):** ``` Explícame el paso a paso, como en anteriores laboratorios, de manera pedagógica```
- **Código recibido (el fragmento, o la ruta del archivo donde está)** No aplica
- **Dónde lo usé (parte, script o pregunta):** Parte A del Laboratorio 7
- **Propósito (para qué lo necesitaba):** Comprender y verificar las operaciones de preparación.
- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Me ayuda a comprender la finalidad de cada una de las operaciones necesarias para preparar el entorno de trabajo, identificar mi instalación de Oracle y comprobar su correcto funcionamiento. Asimismo, me ha permitido entender la importancia de realizar una copia de seguridad inicial y verificar el estado de la base de datos antes de comenzar los casos de optimización del rendimiento.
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

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación. Las instrucciones SQL ejecutadas pertenecen al script oficial.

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

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación. El comando t6 estad PEDIDO pertenece al kit.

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

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación. El comando t6 indices PEDIDO pertenece al kit.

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

## Entrada 41 — C17: Provocar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ docker ps
CONTAINER ID   IMAGE                                                COMMAND                  CREATED       STATUS                 PORTS                                         NAMES
9facb78e8b70   container-registry.oracle.com/database/free:latest   "/bin/bash -c $SCRIP…"   3 weeks ago   Up 3 hours (healthy)   0.0.0.0:1521->1521/tcp, [::]:1521->1521/tcp   oralab-26ai
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ t6 fra
FILE_TYPE               PCT_USADO   ARCHIVOS
---------------------- ---------- ----------
ARCHIVED LOG                25.45         11
BACKUP PIECE                 1.81          4
 LIMITE_MB   USADO_MB        PCT
---------- ---------- ----------
      4096       1117       27.3
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C17 provocar
== Caso C17 ★ · INC-604 de principio a fin: AWR, ASH, ADDM y un solo cambio
>> 6.5/C17_inc604-awr/provocar.sh  ->  salidas/C17_provocar.txt

==================== Línea base del incidente: instantánea AWR, la web en producción (V1) y otra instantánea ====================

-- Instantánea AWR inicial
V1_INI=46
   carga C17_V1: 3 sesiones de la aplicación durante 120 s ...
   carga C17_V1 terminada

-- Instantánea AWR final
V1_FIN=47

-- Hecho. Atención al cliente ha abierto el INC-604. Siguiente fase: caso C17 entender

-- Línea base ANTES de tocar nada (runbook RB-1): t6 base registrar ANTES SQL_ID C17
== Líneas base registradas (T6.LINEA_BASE) ==
HORA     CASO ETIQUETA             SQL_ID         PLAN_HASH       EJEC     MS_EJEC  GETS_EJEC FILAS_EJEC MEJORA
-------- ---- -------------------- ------------- ---------- ---------- ----------- ---------- ---------- ----------
14:30:08 C17  ANTES                0dbx7196jdajy 2571571058       6762       37.01       4969          1 x1.0
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T143008Z_C17_provocar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte F del Laboratorio 7. Caso C17.

- **Propósito (para qué lo necesitaba):** Comprender la creación de una ventana de diagnóstico mediante instantáneas AWR, interpretar la línea base anterior a la intervención, comprobar la disponibilidad de espacio en la FRA y relacionar el SQL_ID y el plan de ejecución con los resultados del caso C07.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Comprobar que el contenedor se encuentra operativo y que la FRA presenta una ocupación del 27,3 %. He ejecutado una carga de tres sesiones durante 120 segundos, delimitada por las instantáneas AWR 46 y 47. La línea base registra un tiempo medio de 37,01 ms y 4.969 lecturas lógicas por ejecución. He identificado que el SQL_ID y el plan coinciden con los del caso C07, aunque será necesario confirmar el diagnóstico mediante las herramientas de análisis del intervalo.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T143008Z_C17_provocar.txt
docs/bitacora/lab7/evidencia/casos/20261212T172618Z_C07_diagnosticar.txt

## Entrada 42 — C17: Entender

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C17 entender
== Caso C17 ★ · INC-604 de principio a fin: AWR, ASH, ADDM y un solo cambio
>> 6.5/C17_inc604-awr/entender.sql  ->  salidas/C17_entender.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF

ETQ        LLAMADAS LLAMADAS_SEG_SESION     P50_MS     P95_MS SLO
-------- ---------- ------------------- ---------- ---------- ----------------
C17_V1         7027                19.5       36.4       38.2 INCUMPLE (< 20)

1 row selected.

ETQ         SNAP_ID HORA
-------- ---------- --------
V1_INI           46 14:28:07
V1_FIN           47 14:30:08

2 rows selected.

-- Lectura: el ticket dice «va lenta»; la telemetría lo convierte en un número que se puede comparar después:
-- la p95 incumple el SLO. Y tenemos un intervalo AWR que cubre exactamente la carga (las dos instantáneas).
-- Lo mismo con la caja de herramientas:   t6 awr lista
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T145110Z_C17_entender.txt
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ find docs/bitacora/lab7/evidencia/herramientas -type f -iname '*fra*'
docs/bitacora/lab7/evidencia/herramientas/20261213T142800Z_t6-fra.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte F del Laboratorio 7. Caso C17.

- **Propósito (para qué lo necesitaba):** Interpretar los indicadores de rendimiento de la aplicación, cuantificar el incumplimiento del SLO, comprender los percentiles de latencia y confirmar el intervalo AWR anterior a la intervención.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Comprobar que la aplicación ha realizado 7.027 llamadas durante la carga de tres sesiones, con una latencia p50 de 36,4 ms y una p95 de 38,2 ms. El objetivo establece una p95 inferior a 20 ms, por lo que existe una desviación del 91 % respecto al umbral. También, confirmar que las instantáneas AWR 46 y 47 delimitan un intervalo de 121 segundos. De esta manera, he convertido un síntoma subjetivo de lentitud en un problema de rendimiento cuantificable.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T143008Z_C17_provocar.txt

docs/bitacora/lab7/evidencia/casos/20261213T145110Z_C17_entender.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T142800Z_t6-fra.txt
```

## Entrada 43 — C17: Diagnóstico integral y recuperación complementaria de ASH y AWR

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```
==================== PROMPT 1 ====================

juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C17 diagnosticar
== Caso C17 ★ · INC-604 de principio a fin: AWR, ASH, ADDM y un solo cambio
>> 6.5/C17_inc604-awr/diagnosticar.sh  ->  salidas/C17_diagnosticar.txt

==================== 1 · ASH: muestras de la web en los últimos 10 minutos, por acción, SQL y evento ====================
[DBA]
[DBA] SYS> ALTER SESSION SET CONTAINER = FREEPDB1;
[DBA]
[DBA] Session altered.
[DBA]
[DBA] SYS> SET ECHO OFF
[DBA]
[DBA] no rows selected
[DBA]

==================== 2 · AWR: las sentencias con más tiempo en el intervalo 46 → 47 (deltas) ====================
[DBA]
[DBA] SYS> ALTER SESSION SET CONTAINER = FREEPDB1;
[DBA]
[DBA] Session altered.
[DBA]
[DBA] SYS> SET ECHO OFF
[DBA]
[DBA] SQL_ID         PLAN_HASH       EJEC        SEG  GETS_EJEC TEXTO
[DBA] ------------- ---------- ---------- ---------- ---------- ------------------------------------------
[DBA] 4hyvggxmf6usw          0          3      285.2   11956842 DECLARE fin TIMESTAMP := SYSTIMESTAMP + NU
[DBA] 0dbx7196jdajy 2571571058       6762      250.3       4969 SELECT /*+ t6_cp_v1 */ COUNT(*), SUM(IMPOR
[DBA] b881wb311grva          0       6251        1.8          1 INSERT INTO T6.APP_LOG (ETQ, MS) VALUES (:
[DBA] bxu1s25bf60rv          0          1         .2      14035 begin prvt_hdm.execute_manual_actions( :db
[DBA]
[DBA] 4 rows selected.
[DBA]

==================== 3 · ADDM del intervalo 46 → 47 (solo los hallazgos y las recomendaciones) ====================
[DBA] Total database time was 300 seconds.
[DBA] The average number of active sessions was 2.46.
[DBA] Summary of Findings
[DBA] 1  Top SQL Statements               2.33 | 94.44         1
[DBA] 2  Resource Manager CPU Throttling  .33 | 13.58          2
[DBA] Finding 1: Top SQL Statements
[DBA] Impact is 2.35 active sessions, 94.44% of total activity.
[DBA]    Recommendation 1: SQL Tuning
[DBA]       Run SQL Tuning Advisor on the SELECT statement with SQL_ID
[DBA]       SQL statement with SQL_ID "0dbx7196jdajy" was executed 6762 times and
[DBA] Finding 2: Resource Manager CPU Throttling
[DBA] Impact is .34 active sessions, 13.58% of total activity.
[DBA]    Recommendation 1: Database Configuration
[DBA]    Recommendation 2: Database Configuration
[DBA]       Impact is .33 active sessions, 13.58% of total activity.

==================== 4 · El plan REAL del SQL que señalan ASH, AWR y ADDM: mira los predicados ====================
[DBA]
[DBA] SYS> ALTER SESSION SET CONTAINER = FREEPDB1;
[DBA]
[DBA] Session altered.
[DBA]
[DBA] SYS> SET SERVEROUTPUT OFF LINESIZE 160
[DBA] SYS> SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(
[DBA]   2    (SELECT sql_id FROM v$sql WHERE sql_text LIKE 'SELECT /*+ t6_cp_v1 */%' AND ROWNUM = 1), NULL, 'TYPICAL -BYTES -NOTE -HINT_REPORT'));
[DBA]
[DBA] PLAN_TABLE_OUTPUT
[DBA] ------------------------------------------------------------------------------------------------------------------------------------------------------
[DBA] SQL_ID  5qgz1p0cut7mx, child number 0
[DBA]
[DBA] BEGIN DBMS_OUTPUT.DISABLE; END;
[DBA]
[DBA] NOTE: cannot fetch plan for SQL_ID: 5qgz1p0cut7mx, CHILD_NUMBER: 0
[DBA]       Please verify value of SQL_ID and CHILD_NUMBER;
[DBA]       It could also be that the plan is no longer in cursor cache (check v$sql_plan)
[DBA]
[DBA] 8 rows selected.
[DBA]
[DBA] SYS> EXIT

-- Lectura: TABLE ACCESS FULL con filter(TO_NUMBER("CODIGO_POSTAL")=:B1). La V1 pasa un NUMBER contra una columna

-- VARCHAR2: Oracle convierte la COLUMNA en cada fila y el índice IX_T6_PED_CP no se puede usar (como en C07).
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T145504Z_C17_diagnosticar.txt


==================== PROMPT 2 ====================

juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ cat scripts/t6/6.5/C17_inc604-awr/diagnosticar.sh
#!/usr/bin/env bash
# C17 · diagnosticar · de lo general a lo concreto: ASH (¿quién y en qué?), AWR (¿qué SQL del intervalo?),
#                      ADDM (¿qué dice el diagnóstico automático?) y, al final, el plan real del cursor.
# Equivale a:  t6 ash 10 tienda_web  ·  t6 awr top INI FIN  ·  t6 awr addm INI FIN  ·  t6 plan SQL_ID
source "$(dirname "$0")/../../_comun.sh"
read -r S1 S2 < <(dba <<'SQL' | tr '\n' ' '
SELECT MAX(DECODE(etq, 'V1_INI', snap_id)) || ' ' || MAX(DECODE(etq, 'V1_FIN', snap_id)) FROM t6.c17_snap;
SQL
)
[ -n "${S2:-}" ] || { echo "Falta el intervalo AWR: ejecuta antes  caso C17 provocar"; exit 2; }
titulo "1 · ASH: muestras de la web en los últimos 10 minutos, por acción, SQL y evento"
sesion DBA "/ as sysdba" <<'SQL'
ALTER SESSION SET CONTAINER = FREEPDB1;
SET ECHO OFF
COLUMN action FORMAT A10
COLUMN evento FORMAT A24
SELECT action, sql_id, NVL(event, 'ON CPU') AS evento, COUNT(*) AS muestras
  FROM v$active_session_history
 WHERE module = 'tienda_web' AND action = 'C17_V1' AND sample_time > SYSDATE - 10 / 1440
 GROUP BY action, sql_id, NVL(event, 'ON CPU') ORDER BY muestras DESC FETCH FIRST 5 ROWS ONLY;
SQL
titulo "2 · AWR: las sentencias con más tiempo en el intervalo $S1 → $S2 (deltas)"
sesion DBA "/ as sysdba" <<SQL
ALTER SESSION SET CONTAINER = FREEPDB1;
SET ECHO OFF
COLUMN texto FORMAT A42
SELECT s.sql_id, s.plan_hash_value AS plan_hash, SUM(s.executions_delta) AS ejec, ROUND(SUM(s.elapsed_time_delta) / 1e6, 1) AS seg,
       ROUND(SUM(s.buffer_gets_delta) / NULLIF(SUM(s.executions_delta), 0)) AS gets_ejec,
       (SELECT SUBSTR(REGEXP_REPLACE(DBMS_LOB.SUBSTR(t.sql_text, 200, 1), '\s+', ' '), 1, 42) FROM awr_pdb_sqltext t
         WHERE t.sql_id = s.sql_id AND ROWNUM = 1) AS texto
  FROM awr_pdb_sqlstat s WHERE s.snap_id > $S1 AND s.snap_id <= $S2
 GROUP BY s.sql_id, s.plan_hash_value ORDER BY seg DESC FETCH FIRST 4 ROWS ONLY;
SQL
titulo "3 · ADDM del intervalo $S1 → $S2 (solo los hallazgos y las recomendaciones)"
sesion DBA "/ as sysdba" <<SQL | grep -aE 'Total database time|average number of active|There are no findings|Summary of Findings|Finding [0-9]|Impact is|Recommendation [0-9]|Run SQL Tuning|was executed [0-9]+ times|^\[DBA\] +[0-9] +[A-Z]' | head -24
ALTER SESSION SET CONTAINER = FREEPDB1;
SET ECHO OFF FEEDBACK OFF
SET LONG 1000000 LONGCHUNKSIZE 1000000 PAGESIZE 0 LINESIZE 130
VARIABLE tarea VARCHAR2(60)
EXEC :tarea := 'T6_C17_ADDM'
BEGIN DBMS_ADDM.DELETE(:tarea); EXCEPTION WHEN OTHERS THEN NULL; END;
/
EXEC DBMS_ADDM.ANALYZE_DB(:tarea, $S1, $S2)
SELECT DBMS_ADDM.GET_REPORT(:tarea) FROM dual;
SQL
titulo "4 · El plan REAL del SQL que señalan ASH, AWR y ADDM: mira los predicados"
sesion DBA "/ as sysdba" <<'SQL'
ALTER SESSION SET CONTAINER = FREEPDB1;
SET SERVEROUTPUT OFF LINESIZE 160
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(
  (SELECT sql_id FROM v$sql WHERE sql_text LIKE 'SELECT /*+ t6_cp_v1 */%' AND ROWNUM = 1), NULL, 'TYPICAL -BYTES -NOTE -HINT_REPORT'));
SQL
paso "Lectura: TABLE ACCESS FULL con filter(TO_NUMBER(\"CODIGO_POSTAL\")=:B1). La V1 pasa un NUMBER contra una columna"
paso "VARCHAR2: Oracle convierte la COLUMNA en cada fila y el índice IX_T6_PED_CP no se puede usar (como en C07)."


==================== PROMPT 3 ====================

14:56:52 E021 SYS@FREE> SET LINESIZE 200
SET PAGESIZE 100

COLUMN accion FORMAT A15
COLUMN sql_id FORMAT A13
COLUMN evento FORMAT A35

SELECT action AS accion,
       sql_id,
       NVL(event, 'ON CPU') AS evento,
       COUNT(*) AS muestras
FROM v$active_session_history
WHERE module = 'tienda_web'
  AND action = 'C17_V1'
  AND sample_time BETWEEN
      TIMESTAMP '2026-12-13 14:28:07'
      AND TIMESTAMP '2026-12-13 14:30:08'
GROUP BY action, sql_id, NVL(event, 'ON CPU')
ORDER BY muestras DESC;14:56:55 E021 SYS@FREE> 14:56:55 E021 SYS@FREE> 14:56:55 E021 SYS@FREE> 14:56:55 E021 SYS@FREE> 14:56:55 E021 SYS@FREE> 14:56:55 E021 SYS@FREE> 14:56:55 E021 SYS@FREE> 14:56:55   2  14:56:55   3  14:56:55   4  14:56:55   5  14:56:55   6  14:56:55   7  14:56:55   8  14:56:55   9  14:56:55  10  14:56:55  11  14:56:55  12

ACCION          SQL_ID        EVENTO                                MUESTRAS
--------------- ------------- ----------------------------------- ----------
C17_V1          0dbx7196jdajy ON CPU                                     257
C17_V1          4hyvggxmf6usw resmgr:cpu quantum                          22
C17_V1          0dbx7196jdajy resmgr:cpu quantum                          14
C17_V1          b881wb311grva resmgr:cpu quantum                           1


==================== PROMPT 4 ====================

14:57:08 E021 SYS@FREE> SELECT sql_id,
       child_number,
       plan_hash_value,
       executions
FROM v$sql
WHERE sql_id = '0dbx7196jdajy';14:57:30   2  14:57:30   3  14:57:30   4  14:57:30   5  14:57:30   6

no rows selected

14:57:31 E021 SYS@FREE> SELECT plan_table_output
FROM TABLE(
    DBMS_XPLAN.DISPLAY_AWR(
        '0dbx7196jdajy',
        2571571058,
        NULL,
        'TYPICAL +PREDICATE'
    )
);14:57:37   2  14:57:37   3  14:57:37   4  14:57:37   5  14:57:37   6  14:57:37   7  14:57:37   8  14:57:37   9

no rows selected


==================== PROMPT 5 ====================

14:58:09 E021 SYS@FREE> SELECT dbid,
       sql_id,
       plan_hash_value,
       COUNT(*) AS operaciones
FROM awr_pdb_sql_plan
WHERE sql_id = '0dbx7196jdajy'
GROUP BY dbid, sql_id, plan_hash_value;14:58:10   2  14:58:10   3  14:58:10   4  14:58:10   5  14:58:10   6  14:58:10   7

      DBID SQL_ID        PLAN_HASH_VALUE OPERACIONES
---------- ------------- --------------- -----------
3457782515 0dbx7196jdajy      2571571058           3

1 row selected.


==================== PROMPT 6 ====================

14:58:46 E021 SYS@FREE> SELECT plan_table_output
FROM TABLE(
    DBMS_XPLAN.DISPLAY_WORKLOAD_REPOSITORY(
        sql_id          => '0dbx7196jdajy',
        plan_hash_value => 2571571058,
        format          => 'TYPICAL +PREDICATE',
        dbid            => 3457782515,
        awr_location    => 'AWR_PDB'
    )
);14:58:48   2  14:58:48   3  14:58:48   4  14:58:48   5  14:58:48   6  14:58:48   7  14:58:48   8  14:58:48   9  14:58:48  10

PLAN_TABLE_OUTPUT
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID 0dbx7196jdajy
--------------------
SELECT /*+ t6_cp_v1 */ COUNT(*), SUM(IMPORTE) FROM T6.PEDIDO WHERE
CODIGO_POSTAL = :B1

Plan hash value: 2571571058

-----------------------------------------------------------------------------
| Id  | Operation          | Name   | Rows  | Bytes | Cost (%CPU)| Time     |
-----------------------------------------------------------------------------
|   0 | SELECT STATEMENT   |        |       |       |  1449 (100)|          |
|   1 |  SORT AGGREGATE    |        |     1 |    11 |            |          |
|*  2 |   TABLE ACCESS FULL| PEDIDO |    91 |  1001 |  1449   (1)| 00:00:01 |
-----------------------------------------------------------------------------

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


36 rows selected.


==================== PROMPT 7 ====================

juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ archivo="docs/bitacora/lab7/evidencia/casos/$(date -u +%Y%m%dT%H%M%SZ)_C17_diagnostico_complementario.txt"

{
    echo "Alumno: E021"
    echo "Caso: C17 - Diagnostico complementario"
    echo "Fecha UTC: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
    echo "Contenedor: $(docker inspect --format '{{.Id}}' oralab-26ai)"
    echo "Intervalo AWR original: 46 - 47"

    docker exec -i oralab-26ai sqlplus -s / as sysdba <<'SQL'
WHENEVER SQLERROR EXIT SQL.SQLCODE
ALTER SESSION SET CONTAINER = FREEPDB1;

SET LINESIZE 200
SET PAGESIZE 100
SET FEEDBACK ON

SHOW USER
SHOW CON_NAME

PROMPT == Identificacion de la base ==
SELECT dbid, name FROM v$database;
SELECT instance_name, startup_time FROM v$instance;

PROMPT == 1. Recuperacion de ASH del intervalo original ==

COLUMN accion FORMAT A15
COLUMN sql_id FORMAT A13
COLUMN evento FORMAT A35

SELECT action AS accion,
       sql_id,
       NVL(event, 'ON CPU') AS evento,
       COUNT(*) AS muestras
FROM v$active_session_history
WHERE module = 'tienda_web'
  AND action = 'C17_V1'
  AND sample_time BETWEEN
      TIMESTAMP '2026-12-13 14:28:07'
      AND TIMESTAMP '2026-12-13 14:30:08'
GROUP BY action, sql_id, NVL(event, 'ON CPU')
ORDER BY muestras DESC;

PROMPT == 2. Localizacion del plan historico ==

SELECT dbid,
       sql_id,
       plan_hash_value,
       COUNT(*) AS operaciones
FROM awr_pdb_sql_plan
sha256sum "$archivo"chivo" 'AWR_PDB'5,REDICATE', ==
Alumno: E021
Caso: C17 - Diagnostico complementario
Fecha UTC: 2026-12-13T15:00:40Z
Contenedor: 9facb78e8b70218d7d502bb555e6339dbb6b5e6482adeedd726146927724081a
Intervalo AWR original: 46 - 47

Session altered.

USER is "SYS"

CON_NAME
------------------------------
FREEPDB1
== Identificacion de la base ==

      DBID NAME
---------- ---------
1509902213 FREE

1 row selected.


INSTANCE_NAME    STARTUP_T
---------------- ---------
FREE             13-DEC-26

1 row selected.

== 1. Recuperacion de ASH del intervalo original ==

ACCION          SQL_ID        EVENTO                                MUESTRAS
--------------- ------------- ----------------------------------- ----------
C17_V1          0dbx7196jdajy ON CPU                                     257
C17_V1          4hyvggxmf6usw resmgr:cpu quantum                          22
C17_V1          0dbx7196jdajy resmgr:cpu quantum                          14
C17_V1          b881wb311grva resmgr:cpu quantum                           1

4 rows selected.

== 2. Localizacion del plan historico ==

      DBID SQL_ID        PLAN_HASH_VALUE OPERACIONES
---------- ------------- --------------- -----------
3457782515 0dbx7196jdajy      2571571058           3

1 row selected.

== 3. Recuperacion del plan desde AWR_PDB ==

PLAN_TABLE_OUTPUT
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID 0dbx7196jdajy
--------------------
SELECT /*+ t6_cp_v1 */ COUNT(*), SUM(IMPORTE) FROM T6.PEDIDO WHERE
CODIGO_POSTAL = :B1

Plan hash value: 2571571058

-----------------------------------------------------------------------------
| Id  | Operation          | Name   | Rows  | Bytes | Cost (%CPU)| Time     |
-----------------------------------------------------------------------------
|   0 | SELECT STATEMENT   |        |       |       |  1449 (100)|          |
|   1 |  SORT AGGREGATE    |        |     1 |    11 |            |          |
|*  2 |   TABLE ACCESS FULL| PEDIDO |    91 |  1001 |  1449   (1)| 00:00:01 |
-----------------------------------------------------------------------------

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


36 rows selected.

Evidencia: docs/bitacora/lab7/evidencia/casos/20261213T150040Z_C17_diagnostico_complementario.txt
ab174a6708e9ef856f5469aeda67c8fd02776b9d3f5c6a5d558b5aa74ede9c00  docs/bitacora/lab7/evidencia/casos/20261213T150040Z_C17_diagnostico_complementario.txt

```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

Inspección del script original:

```bash
cat scripts/t6/6.5/C17_inc604-awr/diagnosticar.sh
```

Recuperación de las muestras ASH correspondientes al
intervalo original:

```sql
SET LINESIZE 200
SET PAGESIZE 100

COLUMN accion FORMAT A15
COLUMN sql_id FORMAT A13
COLUMN evento FORMAT A35

SELECT action AS accion,
       sql_id,
       NVL(event, 'ON CPU') AS evento,
       COUNT(*) AS muestras
FROM v$active_session_history
WHERE module = 'tienda_web'
  AND action = 'C17_V1'
  AND sample_time BETWEEN
      TIMESTAMP '2026-12-13 14:28:07'
      AND TIMESTAMP '2026-12-13 14:30:08'
GROUP BY action, sql_id, NVL(event, 'ON CPU')
ORDER BY muestras DESC;
```

Búsqueda del cursor en memoria:

```sql
SELECT sql_id,
       child_number,
       plan_hash_value,
       executions
FROM v$sql
WHERE sql_id = '0dbx7196jdajy';
```

Primer intento de recuperación del plan histórico:

```sql
SELECT plan_table_output
FROM TABLE(
    DBMS_XPLAN.DISPLAY_AWR(
        '0dbx7196jdajy',
        2571571058,
        NULL,
        'TYPICAL +PREDICATE'
    )
);
```

Localización del plan histórico en la PDB:

```sql
SELECT dbid,
       sql_id,
       plan_hash_value,
       COUNT(*) AS operaciones
FROM awr_pdb_sql_plan
WHERE sql_id = '0dbx7196jdajy'
GROUP BY dbid, sql_id, plan_hash_value;
```

Recuperación satisfactoria del plan:

```sql
SELECT plan_table_output
FROM TABLE(
    DBMS_XPLAN.DISPLAY_WORKLOAD_REPOSITORY(
        sql_id          => '0dbx7196jdajy',
        plan_hash_value => 2571571058,
        format          => 'TYPICAL +PREDICATE',
        dbid            => 3457782515,
        awr_location    => 'AWR_PDB'
    )
);
```

Generación de la evidencia complementaria:

```bash
archivo="docs/bitacora/lab7/evidencia/casos/$(date -u +%Y%m%dT%H%M%SZ)_C17_diagnostico_complementario.txt"

{
    echo "Alumno: E021"
    echo "Caso: C17 - Diagnostico complementario"
    echo "Fecha UTC: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
    echo "Contenedor: $(docker inspect --format '{{.Id}}' oralab-26ai)"
    echo "Intervalo AWR original: 46 - 47"

    docker exec -i oralab-26ai sqlplus -s / as sysdba <<'SQL'
WHENEVER SQLERROR EXIT SQL.SQLCODE
ALTER SESSION SET CONTAINER = FREEPDB1;

SET LINESIZE 200
SET PAGESIZE 100
SET FEEDBACK ON

SHOW USER
SHOW CON_NAME

PROMPT == Identificacion de la base ==
SELECT dbid, name FROM v$database;
SELECT instance_name, startup_time FROM v$instance;

PROMPT == 1. Recuperacion de ASH del intervalo original ==

COLUMN accion FORMAT A15
COLUMN sql_id FORMAT A13
COLUMN evento FORMAT A35

SELECT action AS accion,
       sql_id,
       NVL(event, 'ON CPU') AS evento,
       COUNT(*) AS muestras
FROM v$active_session_history
WHERE module = 'tienda_web'
  AND action = 'C17_V1'
  AND sample_time BETWEEN
      TIMESTAMP '2026-12-13 14:28:07'
      AND TIMESTAMP '2026-12-13 14:30:08'
GROUP BY action, sql_id, NVL(event, 'ON CPU')
ORDER BY muestras DESC;

PROMPT == 2. Localizacion del plan historico ==

SELECT dbid,
       sql_id,
       plan_hash_value,
       COUNT(*) AS operaciones
FROM awr_pdb_sql_plan
WHERE sql_id = '0dbx7196jdajy'
GROUP BY dbid, sql_id, plan_hash_value;

PROMPT == 3. Recuperacion del plan desde AWR_PDB ==

SELECT plan_table_output
FROM TABLE(
    DBMS_XPLAN.DISPLAY_WORKLOAD_REPOSITORY(
        sql_id          => '0dbx7196jdajy',
        plan_hash_value => 2571571058,
        format          => 'TYPICAL +PREDICATE',
        dbid            => 3457782515,
        awr_location    => 'AWR_PDB'
    )
);

EXIT
SQL
} | tee "$archivo"

echo "Evidencia: $archivo"
sha256sum "$archivo"
```

Fuente técnica complementaria:

https://docs.oracle.com/en/database/oracle/oracle-database/26/arpls/DBMS_XPLAN.html

- **Dónde lo usé (parte, script o pregunta):** Parte F del Laboratorio 7. Caso C17: Diagnosticar.
Script original inspeccionado: scripts/t6/6.5/C17_inc604-awr/diagnosticar.sh

- **Propósito (para qué lo necesitaba):** Comprender los resultados de ASH, AWR y ADDM, investigar la ausencia de muestras ASH y del cursor objetivo, recuperar el plan histórico almacenado en el repositorio AWR de FREEPDB1, confirmar la causa raíz del incidente y conservar una evidencia complementaria reproducible sin repetir la carga de trabajo original.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Durante el diagnóstico de C17 se ha podido detectaro que la consulta ASH original no recuperaba muestras porque utilizaba una ventana temporal de diez minutos que ya no coincidía con la carga. Ha sido sustituido dicho filtro por el intervalo comprendido entre las instantáneas 46 y 47, recuperando 294 muestras, de las cuales 271 corresponden al SQL_ID 0dbx7196jdajy.

También he comprobado que el cursor ya no estaba disponible en V$SQL y que DISPLAY_AWR no recuperaba el plan. Mediante AWR_PDB_SQL_PLAN he localizado el plan histórico y he utilizado DISPLAY_WORKLOAD_REPOSITORY indicando el DBID de la PDB. El plan confirma un TABLE ACCESS FULL provocado por la conversión implícita de CODIGO_POSTAL. Finalmente, he guardado una evidencia complementaria y calculado su SHA-256, sin repetir la carga ni modificar los datos.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencias oficiales relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T143008Z_C17_provocar.txt

docs/bitacora/lab7/evidencia/casos/20261213T145110Z_C17_entender.txt

docs/bitacora/lab7/evidencia/casos/20261213T145504Z_C17_diagnosticar.txt

Evidencia complementaria generada por el alumno: docs/bitacora/lab7/evidencia/casos/20261213T150040Z_C17_diagnostico_complementario.txt

Evidencia previa relacionada con la misma sentencia: docs/bitacora/lab7/evidencia/casos/20261212T172618Z_C07_diagnosticar.txt

SHA-256 calculado: ab174a6708e9ef856f5469aeda67c8fd02776b9d3f5c6a5d558b5aa74ede9c00

No se modificaron los scripts originales ni se repitió la carga V1.

## Entrada 44 — C17: Solucionar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C17 solucionar
== Caso C17 ★ · INC-604 de principio a fin: AWR, ASH, ADDM y un solo cambio
>> 6.5/C17_inc604-awr/solucionar.sql  ->  salidas/C17_solucionar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET LINESIZE 160 SERVEROUTPUT OFF
SYS@FREE> COLUMN argumento FORMAT A20
SYS@FREE> COLUMN tipo FORMAT A10
SYS@FREE> COLUMN procedimiento FORMAT A22
SYS@FREE> SELECT subprogram_id, package_name || '.' || object_name AS procedimiento, argument_name AS argumento, data_type AS tipo
  2    FROM dba_arguments WHERE owner = 'T6' AND package_name = 'APP' AND object_name LIKE 'BUSCAR_CP%' ORDER BY 1;

SUBPROGRAM_ID PROCEDIMIENTO          ARGUMENTO            TIPO
------------- ---------------------- -------------------- ----------
            5 APP.BUSCAR_CP_V1       P_CP                 NUMBER
            6 APP.BUSCAR_CP_V2       P_CP                 VARCHAR2

2 rows selected.

SYS@FREE> PROMPT == Prueba de humo de la V2 antes de la carga: 20 búsquedas y su plan ==
== Prueba de humo de la V2 antes de la carga: 20 búsquedas y su plan ==
SYS@FREE> SET ECHO OFF

PL/SQL procedure successfully completed.

PLAN_TABLE_OUTPUT
------------------------------------------------------------------------------------------------------------------------------------------------------
EXPLAINED SQL STATEMENT:
------------------------
SELECT /*+ t6_cp_v2 */ COUNT(*), SUM(IMPORTE) FROM T6.PEDIDO WHERE
CODIGO_POSTAL = :B1

Plan hash value: 2982358210

-------------------------------------------------------------
| Id  | Operation                            | Name         |
-------------------------------------------------------------
|   0 | SELECT STATEMENT                     |              |
|   1 |  SORT AGGREGATE                      |              |
|   2 |   TABLE ACCESS BY INDEX ROWID BATCHED| PEDIDO       |
|*  3 |    INDEX RANGE SCAN                  | IX_T6_PED_CP |
-------------------------------------------------------------

Predicate Information (identified by operation id):
---------------------------------------------------

   3 - access("CODIGO_POSTAL"=:B1)

21 rows selected.

-- El despliegue: la web llama a buscar_cp_v2(TO_CHAR(:cp)). La fase validar repite LA MISMA carga con la V2.
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T150401Z_C17_solucionar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte F del Laboratorio 7.

- **Propósito (para qué lo necesitaba):** Comprender la intervención mediante un único cambio, interpretar los tipos de datos de los parámetros de ambas versiones, analizar la prueba de humo y comprobar la recuperación del acceso mediante el índice existente.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Comprobar mediante DBA_ARGUMENTS que la versión V1 utiliza un parámetro NUMBER, mientras que V2 utiliza VARCHAR2. La intervención consiste exclusivamente en utilizar la versión compatible con el tipo de dato de CODIGO_POSTAL. Tras realizar una prueba de humo de 20 búsquedas, he obtenido el plan 2982358210, que utiliza INDEX RANGE SCAN sobre IX_T6_PED_CP y elimina la conversión implícita de la columna. Queda pendiente comprobar el cumplimiento del SLO mediante la repetición de la carga original.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T145504Z_C17_diagnosticar.txt

docs/bitacora/lab7/evidencia/casos/20261213T150040Z_C17_diagnostico_complementario.txt

docs/bitacora/lab7/evidencia/casos/20261213T150401Z_C17_solucionar.txt
```

## Entrada 45 — C17: Validar

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ t6 fra
FILE_TYPE               PCT_USADO   ARCHIVOS
---------------------- ---------- ----------
ARCHIVED LOG                25.45         11
BACKUP PIECE                 1.81          4
 LIMITE_MB   USADO_MB        PCT
---------- ---------- ----------
      4096       1117       27.3
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C17 validar
== Caso C17 ★ · INC-604 de principio a fin: AWR, ASH, ADDM y un solo cambio
>> 6.5/C17_inc604-awr/validar.sh  ->  salidas/C17_validar.txt
   carga C17_V2: 3 sesiones de la aplicación durante 120 s ...
   carga C17_V2 terminada
OK    SLO de la búsqueda: p95 V2 = .58 ms (< 20) · antes 38.2 ms
OK    Capacidad con la misma carga: 34215 búsquedas frente a 7027
OK    AWR (deltas del intervalo): lecturas por ejecución 93 en V2 frente a 4969 en V1
OK    Línea base ANTES y DESPUES registradas (t6 base ver C17)
OK    La V2 usa el índice IX_T6_PED_CP
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T150916Z_C17_validar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación y cálculo de las mejoras experimentales.

- **Dónde lo usé (parte, script o pregunta):** Parte F del Laboratorio 7.

- **Propósito (para qué lo necesitaba):** Interpretar las cinco validaciones oficiales, cuantificar la reducción de la latencia p95, el aumento de la capacidad de procesamiento y la reducción de las lecturas lógicas por ejecución mediante los deltas de AWR.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Se ha repetido la carga de trabajo con tres sesiones durante 120 segundos, utilizando exclusivamente la versión V2. Las cinco comprobaciones han resultado satisfactorias. La latencia p95 ha disminuido de 38,2 a 0,58 ms, lo que supone una reducción del 98,48 %. La capacidad de procesamiento se ha multiplicado por 4,87 y las lecturas lógicas por ejecución han disminuido de 4.969 a 93, una reducción del 98,13 %. Con ello se ha podido constatar como la  corrección del tipo de dato del parámetro permite cumplir el SLO sin incrementar los recursos ni crear nuevos índices.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T143008Z_C17_provocar.txt

docs/bitacora/lab7/evidencia/casos/20261213T145110Z_C17_entender.txt

docs/bitacora/lab7/evidencia/casos/20261213T150401Z_C17_solucionar.txt

docs/bitacora/lab7/evidencia/casos/20261213T150916Z_C17_validar.txt
```

## Entrada 46 — C17: Observar y cierre del incidente INC-604

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C17 observar
== Caso C17 ★ · INC-604 de principio a fin: AWR, ASH, ADDM y un solo cambio
>> 6.5/C17_inc604-awr/observar.sql  ->  salidas/C17_observar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF LINESIZE 160

VERSION SQL_ID        PLAN_HASH_VALUE EJECUCIONES MS_POR_EJEC GETS_POR_EJEC
------- ------------- --------------- ----------- ----------- -------------
V1      0dbx7196jdajy      2571571058        6762       37.01          4969
V2      53mx77snb43uw      2982358210       34151         .28            93

2 rows selected.

== El plan de la V1, guardado en AWR (sirve aunque el cursor ya no esté en memoria) ==
-- En una PDB: awr_location => 'AWR_PDB'. Sin él se lee el AWR de la raíz y no sale nada.

PLAN_TABLE_OUTPUT
------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID 0dbx7196jdajy
--------------------
SELECT /*+ t6_cp_v1 */ COUNT(*), SUM(IMPORTE) FROM T6.PEDIDO WHERE
CODIGO_POSTAL = :B1

Plan hash value: 2571571058

----------------------------------------------------------
| Id  | Operation          | Name   | Rows | Cost (%CPU)|
----------------------------------------------------------
|   0 | SELECT STATEMENT   |        |       |  1449 (100)|
|   1 |  SORT AGGREGATE    |        |     1 |            |
|   2 |   TABLE ACCESS FULL| PEDIDO |    91 |  1449   (1)|
----------------------------------------------------------

15 rows selected.

== Lo que debes retener (método de los 8 pasos, playbook PB-2) ==
1. Definir: el síntoma en SLI y SLO (p95 < 20 ms), no en adjetivos. Línea base ANTES de tocar nada (t6 base, t6 awr snap).
2. De lo general a lo concreto: ASH dice quién y en qué; AWR, qué SQL del intervalo; ADDM lo cuantifica; el plan, por qué.
3. UN solo cambio y la MISMA carga para medir: así la mejora tiene una causa demostrable.
4. La evidencia del cierre: AWR antes y después del mismo SQL (deltas), no una impresión.
5. Variante de examen: ADDM propone «SQL Tuning Advisor» o un índice; la causa real era el tipo de dato (caso C21).
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T151154Z_C17_observar.txt
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ t6 base ver C17
== Líneas base registradas (T6.LINEA_BASE) ==

HORA     CASO ETIQUETA             SQL_ID         PLAN_HASH       EJEC     MS_EJEC  GETS_EJEC FILAS_EJEC MEJORA
-------- ---- -------------------- ------------- ---------- ---------- ----------- ---------- ---------- ----------
14:30:08 C17  ANTES                0dbx7196jdajy 2571571058       6762       37.01       4969          1 x1.0
15:09:16 C17  DESPUES              53mx77snb43uw 2982358210      34151        0.28         93          1 x132.2
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ t6 fra
FILE_TYPE               PCT_USADO   ARCHIVOS
---------------------- ---------- ----------
ARCHIVED LOG                25.45         11
BACKUP PIECE                 1.81          4
 LIMITE_MB   USADO_MB        PCT
---------- ---------- ----------
      4096       1117       27.3
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ find docs/bitacora/lab7/evidencia/herramientas -type f | sort
docs/bitacora/lab7/evidencia/herramientas/20261212T155320Z_t6-salud.txt
docs/bitacora/lab7/evidencia/herramientas/20261213T121144Z_t6-estad.txt
docs/bitacora/lab7/evidencia/herramientas/20261213T125624Z_t6-estad.txt
docs/bitacora/lab7/evidencia/herramientas/20261213T131135Z_t6-estad.txt
docs/bitacora/lab7/evidencia/herramientas/20261213T132244Z_t6-indices.txt
docs/bitacora/lab7/evidencia/herramientas/20261213T142800Z_t6-fra.txt
docs/bitacora/lab7/evidencia/herramientas/20261213T143008Z_t6-base.txt
docs/bitacora/lab7/evidencia/herramientas/20261213T150710Z_t6-fra.txt
docs/bitacora/lab7/evidencia/herramientas/20261213T150916Z_t6-base.txt
docs/bitacora/lab7/evidencia/herramientas/20261213T151159Z_t6-base.txt
docs/bitacora/lab7/evidencia/herramientas/20261213T151205Z_t6-fra.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica a la interpretación de los resultados. Se han utilizado las herramientas del kit para consultar las líneas base y la FRA.

- **Dónde lo usé (parte, script o pregunta):** Parte F del Laboratorio 7.

- **Propósito (para qué lo necesitaba):** Interpretar las métricas definitivas de AWR, comparar las líneas base ANTES y DESPUES, diferenciar el tiempo medio SQL de la latencia p95, cuantificar el trabajo lógico acumulado y comprobar el estado final de la FRA.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Comparar los resultados de ambas versiones mediante los deltas de AWR y las líneas base registradas. El tiempo medio SQL ha disminuido de 37,01 a 0,28 ms, lo que supone una mejora de aproximadamente 132,2 veces. Las lecturas lógicas por ejecución han pasado de 4.969 a 93 y la latencia p95 ha descendido a 0,58 ms, cumpliendo el SLO establecido. También se ha podido verificar como el plan original continúa disponible en el histórico AWR de la PDB y que la ocupación de la FRA se ha mantenido en el 27,3 %. Los resultados permiten cerrar el incidente tras aplicar un único cambio en la aplicación.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencias oficiales relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T143008Z_C17_provocar.txt

docs/bitacora/lab7/evidencia/casos/20261213T145110Z_C17_entender.txt

docs/bitacora/lab7/evidencia/casos/20261213T145504Z_C17_diagnosticar.txt

docs/bitacora/lab7/evidencia/casos/20261213T150401Z_C17_solucionar.txt

docs/bitacora/lab7/evidencia/casos/20261213T150916Z_C17_validar.txt

docs/bitacora/lab7/evidencia/casos/20261213T151154Z_C17_observar.txt

Evidencia complementaria:

docs/bitacora/lab7/evidencia/casos/20261213T150040Z_C17_diagnostico_complementario.txt

Evidencias de las herramientas:

docs/bitacora/lab7/evidencia/herramientas/20261213T142800Z_t6-fra.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T143008Z_t6-base.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T150710Z_t6-fra.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T150916Z_t6-base.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T151159Z_t6-base.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T151205Z_t6-fra.txt

## Entrada 47 — C18: Provocar y entender la regresión del plan

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

Primer prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C18 provocar
== Caso C18 ★ · El plan bueno no se pierde: SQL Plan Management
>> 6.5/C18_spm/provocar.sh  ->  salidas/C18_provocar.txt

==================== Lunes: el informe de pendientes con el histograma de ESTADO (y AWR guardando lo que pasa) ====================
LUNES        plan 1767728868  212 lecturas/ejecución  2.6 ms  línea base: (ninguna)

==================== Noche: la tarea de estadísticas recoge PEDIDO con las preferencias de la tabla (SIZE 1: sin histograma) ====================
Preferencia METHOD_OPT de PEDIDO: FOR ALL COLUMNS SIZE 1

==================== Martes: el mismo informe ====================
MARTES       plan 2571571058  5227 lecturas/ejecución  11 ms  línea base: (ninguna)

-- Hecho. Los de finanzas dicen que «el informe de pendientes tarda más desde hoy». Siguiente fase: caso C18 entender
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T151542Z_C18_provocar.txt
```

Segundo prompt:

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C18 entender
== Caso C18 ★ · El plan bueno no se pierde: SQL Plan Management
>> 6.5/C18_spm/entender.sql  ->  salidas/C18_entender.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF

DIA      SQL_ID        PLAN_HASH_VALUE       EJEC  GETS_EJEC
-------- ------------- --------------- ---------- ----------
LUNES    8hn59jfgw00y7      1767728868         20        212
MARTES   8hn59jfgw00y7      2571571058         20       5227

2 rows selected.

-- Lectura: el mismo SQL_ID con otro PLAN_HASH_VALUE y varias veces más lecturas por ejecución. Nadie ha tocado
-- el código: ha cambiado el entorno del optimizador (las estadísticas). Es el síntoma de una regresión de plan.
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T151650Z_C18_entender.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación y cálculo de las métricas de rendimiento.

- **Dónde lo usé (parte, script o pregunta):** Parte F del Laboratorio 7. Caso C18: Provocar y Entender.

- **Propósito (para qué lo necesitaba):** Comprender una regresión del plan de ejecución provocada por la recogida de estadísticas sin histogramas, diferenciar SQL_ID y PLAN_HASH_VALUE y cuantificar el incremento del tiempo y del trabajo lógico de la misma sentencia SQL.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Al reproducir una regresión de rendimiento mediante la recogida de estadísticas sin histogramas, se ha podido comprobar como la sentencia conserva el SQL_ID 8hn59jfgw00y7, pero su plan cambia de 1767728868 a 2571571058. Las lecturas lógicas por ejecución aumentan de 212 a 5.227 y el tiempo pasa de 2,6 a 11 ms. Como ambos experimentos realizan 20 ejecuciones, he podido comparar el trabajo lógico bajo las mismas condiciones de número de ejecuciones. La regresión se produce sin modificar el código de la sentencia.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T151542Z_C18_provocar.txt

docs/bitacora/lab7/evidencia/casos/20261213T151650Z_C18_entender.txt

## Entrada 48 — C18: Diagnosticar la regresión del plan

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C18 diagnosticar
== Caso C18 ★ · El plan bueno no se pierde: SQL Plan Management
>> 6.5/C18_spm/diagnosticar.sql  ->  salidas/C18_diagnosticar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET LINESIZE 160 SERVEROUTPUT OFF
SYS@FREE> PROMPT == El plan de hoy (cursor en memoria) ==
== El plan de hoy (cursor en memoria) ==
SYS@FREE> SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(
  2    (SELECT sql_id FROM v$sql WHERE sql_text LIKE 'SELECT /* t6_c18_pendientes */%' AND ROWNUM = 1),
  3    (SELECT MAX(child_number) FROM v$sql WHERE sql_text LIKE 'SELECT /* t6_c18_pendientes */%' AND is_shareable = 'Y'), 'BASIC +ROWS +COST'));

PLAN_TABLE_OUTPUT
------------------------------------------------------------------------------------------------------------------------------------------------------
EXPLAINED SQL STATEMENT:
------------------------
SELECT /* t6_c18_pendientes */ COUNT(*), SUM(importe),
MAX(fecha_pedido) FROM t6.pedido WHERE estado = 'P'

Plan hash value: 2571571058

----------------------------------------------------------
| Id  | Operation          | Name   | Rows  | Cost (%CPU)|
----------------------------------------------------------
|   0 | SELECT STATEMENT   |        |       |  1450 (100)|
|   1 |  SORT AGGREGATE    |        |     1 |            |
|   2 |   TABLE ACCESS FULL| PEDIDO |   250K|  1450   (1)|
----------------------------------------------------------

15 rows selected.

SYS@FREE> PROMPT == Los planes que AWR conoce de este SQL (el del lunes sigue ahí) ==
== Los planes que AWR conoce de este SQL (el del lunes sigue ahí) ==
SYS@FREE> SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY_WORKLOAD_REPOSITORY(
  2    sql_id => (SELECT sql_id FROM v$sql WHERE sql_text LIKE 'SELECT /* t6_c18_pendientes */%' AND ROWNUM = 1),
  3    format => 'BASIC +ROWS +COST', awr_location => 'AWR_PDB'));

PLAN_TABLE_OUTPUT
------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID 8hn59jfgw00y7
--------------------
SELECT /* t6_c18_pendientes */ COUNT(*), SUM(importe),
MAX(fecha_pedido) FROM t6.pedido WHERE estado = 'P'

Plan hash value: 1767728868

--------------------------------------------------------------------------------------
| Id  | Operation                            | Name             | Rows  | Cost (%CPU)|
--------------------------------------------------------------------------------------
|   0 | SELECT STATEMENT                     |                  |       |   241 (100)|
|   1 |  SORT AGGREGATE                      |                  |     1 |            |
|   2 |   TABLE ACCESS BY INDEX ROWID BATCHED| PEDIDO           | 20000 |   241   (0)|
|   3 |    INDEX RANGE SCAN                  | IX_T6_PED_ESTADO | 20000 |    39   (0)|
--------------------------------------------------------------------------------------

16 rows selected.

SYS@FREE> PROMPT == Lo que cambió: el histograma de ESTADO ha desaparecido en la recogida nocturna ==
== Lo que cambió: el histograma de ESTADO ha desaparecido en la recogida nocturna ==
SYS@FREE> COLUMN column_name FORMAT A12
SYS@FREE> SELECT column_name, num_distinct, histogram, TO_CHAR(last_analyzed, 'HH24:MI:SS') AS analizada
  2    FROM dba_tab_col_statistics WHERE owner = 'T6' AND table_name = 'PEDIDO' AND column_name = 'ESTADO';

COLUMN_NAME  NUM_DISTINCT HISTOGRAM       ANALIZAD
------------ ------------ --------------- --------
ESTADO                  4 NONE            15:15:40

1 row selected.

SYS@FREE> SELECT TO_CHAR(stats_update_time, 'YYYY-MM-DD HH24:MI:SS') AS recogidas FROM dba_tab_stats_history
  2   WHERE owner = 'T6' AND table_name = 'PEDIDO' ORDER BY stats_update_time DESC FETCH FIRST 3 ROWS ONLY;

RECOGIDAS
-------------------
2026-12-13 15:15:41
2026-12-13 15:15:37
2026-12-13 13:08:37

3 rows selected.

SYS@FREE> PROMPT -- Lectura: sin histograma, ESTADO = 'P' se estima en 1/4 de la tabla (250 000) y el optimizador prefiere
-- Lectura: sin histograma, ESTADO = 'P' se estima en 1/4 de la tabla (250 000) y el optimizador prefiere
SYS@FREE> PROMPT -- recorrerla entera. Con histograma sabe que son 20 000 y usa el índice. Arreglar las estadísticas es una
-- recorrerla entera. Con histograma sabe que son 20 000 y usa el índice. Arreglar las estadísticas es una
SYS@FREE> PROMPT -- solución (C13); SPM es la otra: que el plan probado no se pierda aunque el entorno vuelva a cambiar.
-- solución (C13); SPM es la otra: que el plan probado no se pierda aunque el entorno vuelva a cambiar.
SYS@FREE> EXIT
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T151905Z_C18_diagnosticar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación de los planes de ejecución y las estadísticas.

- **Dónde lo usé (parte, script o pregunta):** Parte F del Laboratorio 7. Caso C18: Diagnosticar.

- **Propósito (para qué lo necesitaba):** Comparar el plan histórico del lunes con el plan actual del martes, comprender cómo afecta
la desaparición del histograma de ESTADO a la estimación de cardinalidad e identificar las alternativas de intervención mediante estadísticas o SQL Plan Management.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Recuperar el plan del martes mediante DISPLAY_CURSOR y el plan histórico del lunes mediante DISPLAY_WORKLOAD_REPOSITORY. Comprobar que la desaparición del histograma de ESTADO incrementa la cardinalidad estimada de 20.000 a 250.000 registros. Al disponer de cuatro valores distintos y no tener histograma, el optimizador realiza una estimación uniforme del 25 % de la tabla y selecciona un Full Table Scan. El plan anterior utilizaba el índice IX_T6_PED_ESTADO y realizaba considerablemente menos lecturas. La intervención mediante SPM permitirá recuperar el plan probado sin modificar inmediatamente las estadísticas.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T151542Z_C18_provocar.txt

docs/bitacora/lab7/evidencia/casos/20261213T151650Z_C18_entender.txt

docs/bitacora/lab7/evidencia/casos/20261213T151905Z_C18_diagnosticar.txt
```

## Entrada 49 — C18: Solucionar mediante SQL Plan Management

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C18 solucionar
== Caso C18 ★ · El plan bueno no se pierde: SQL Plan Management
>> 6.5/C18_spm/solucionar.sh  ->  salidas/C18_solucionar.txt

==================== 1 · Cargar el plan del lunes desde el AWR de la PDB como línea base (SQL plan baseline) ====================
[DBA]
[DBA] SYS> ALTER SESSION SET CONTAINER = FREEPDB1;
[DBA]
[DBA] Session altered.
[DBA]
[DBA] SYS> SET SERVEROUTPUT ON
[DBA] SYS> COLUMN origin FORMAT A26
[DBA] SYS> COLUMN plan_name FORMAT A32
[DBA] SYS> DECLARE n PLS_INTEGER; i NUMBER; f NUMBER; bueno NUMBER;
[DBA]   2  BEGIN
[DBA]   3    SELECT MAX(DECODE(etq, 'LUNES_INI', snap_id)), MAX(DECODE(etq, 'LUNES_FIN', snap_id)) INTO i, f FROM t6.c18_snap;
[DBA]   4    -- el plan del lunes se elige por sus NÚMEROS en AWR: el de menos lecturas por ejecución en ese intervalo
[DBA]   5    SELECT plan_hash_value INTO bueno FROM (
[DBA]   6      SELECT q.plan_hash_value, SUM(q.buffer_gets_delta) / NULLIF(SUM(q.executions_delta), 0) g
[DBA]   7        FROM awr_pdb_sqlstat q JOIN awr_pdb_sqltext t ON t.sql_id = q.sql_id
[DBA]   8       WHERE q.snap_id > i AND q.snap_id <= f AND DBMS_LOB.SUBSTR(t.sql_text, 40, 1) LIKE 'SELECT /* t6_c18_pendientes */%'
[DBA]   9       GROUP BY q.plan_hash_value HAVING SUM(q.executions_delta) > 0 ORDER BY g FETCH FIRST 1 ROW ONLY);
[DBA]  10    DBMS_OUTPUT.PUT_LINE('Plan del lunes en AWR (snapshots ' || i || ' a ' || f || '): ' || bueno);
[DBA]  11    n := DBMS_SPM.LOAD_PLANS_FROM_AWR(begin_snap => i, end_snap => f,
[DBA]  12           basic_filter => q'[sql_text LIKE 'SELECT /* t6_c18_pendientes */%' AND plan_hash_value = ]' || bueno);
[DBA]  13    DBMS_OUTPUT.PUT_LINE('Planes cargados desde AWR como línea base aceptada: ' || n);
[DBA]  14  END;
[DBA]  15  /
[DBA] Plan del lunes en AWR (snapshots 50 a 51): 1767728868
[DBA] Planes cargados desde AWR como línea base aceptada: 1
[DBA]
[DBA] PL/SQL procedure successfully completed.
[DBA]
[DBA] SYS> SELECT plan_name, enabled, accepted, fixed, origin FROM dba_sql_plan_baselines WHERE sql_text LIKE 'SELECT /* t6_c18_pendientes */%';
[DBA]
[DBA] PLAN_NAME                        ENA ACC FIX ORIGIN
[DBA] -------------------------------- --- --- --- --------------------------
[DBA] SQL_PLAN_0a27u7nan424ba00b9863   YES YES NO  MANUAL-LOAD-FROM-AWR
[DBA]
[DBA] 1 row selected.
[DBA]
[DBA] SYS> EXIT

==================== 2 · El mismo informe, con las estadísticas del martes (sin histograma) ====================
CON_SPM      plan 1767728868  248 lecturas/ejecución  7.9 ms  línea base: SQL_PLAN_0a27u7nan424ba00b9863
[DBA]
[DBA] SYS> ALTER SESSION SET CONTAINER = FREEPDB1;
[DBA]
[DBA] Session altered.
[DBA]
[DBA] SYS> SET SERVEROUTPUT OFF LINESIZE 160
[DBA] SYS> SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY_CURSOR(
[DBA]   2    (SELECT sql_id FROM v$sql WHERE sql_text LIKE 'SELECT /* t6_c18_pendientes */%' AND sql_plan_baseline IS NOT NULL AND ROWNUM = 1),
[DBA]   3    (SELECT MAX(child_number) FROM v$sql WHERE sql_text LIKE 'SELECT /* t6_c18_pendientes */%' AND sql_plan_baseline IS NOT NULL),
[DBA]   4    'BASIC +ROWS +NOTE'));
[DBA]
[DBA] PLAN_TABLE_OUTPUT
[DBA] ------------------------------------------------------------------------------------------------------------------------------------------------------
[DBA] EXPLAINED SQL STATEMENT:
[DBA] ------------------------
[DBA] SELECT /* t6_c18_pendientes */ COUNT(*), SUM(importe),
[DBA] MAX(fecha_pedido) FROM t6.pedido WHERE estado = 'P'
[DBA]
[DBA] Plan hash value: 1767728868
[DBA]
[DBA] -------------------------------------------------------------------------
[DBA] | Id  | Operation                            | Name             | Rows  |
[DBA] -------------------------------------------------------------------------
[DBA] |   0 | SELECT STATEMENT                     |                  |       |
[DBA] |   1 |  SORT AGGREGATE                      |                  |     1 |
[DBA] |   2 |   TABLE ACCESS BY INDEX ROWID BATCHED| PEDIDO           |   250K|
[DBA] |   3 |    INDEX RANGE SCAN                  | IX_T6_PED_ESTADO |   250K|
[DBA] -------------------------------------------------------------------------
[DBA]
[DBA] Note
[DBA] -----
[DBA]    - SQL plan baseline SQL_PLAN_0a27u7nan424ba00b9863 used for this statement
[DBA]
[DBA] 20 rows selected.
[DBA]
[DBA] SYS> EXIT
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T152210Z_C18_solucionar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación del script y de sus resultados.

- **Dónde lo usé (parte, script o pregunta):** Parte F del Laboratorio 7. Caso C18: Solucionar.

- **Propósito (para qué lo necesitaba):** Comprender la recuperación de un plan eficiente desde AWR mediante SQL Plan Management, interpretar los atributos de una SQL Plan Baseline, cuantificar la mejora obtenida y distinguir la recuperación del plan de la corrección de las estadísticas.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Se ha recuperado el plan eficiente del lunes desde las instantáneas AWR 50 y 51 mediante DBMS_SPM.LOAD_PLANS_FROM_AWR. La línea base creada está habilitada y aceptada, pero no es fija. Ha sido comprobado mediante DBMS_XPLAN que Oracle utiliza nuevamente el plan 1767728868 y el índice IX_T6_PED_ESTADO. Las lecturas lógicas por ejecución han disminuido de 5.227 a 248, lo que supone una reducción del 95,26 %. Sin embargo, la cardinalidad estimada sigue siendo de 250.000 registros porque no se ha restaurado el histograma. SPM permite mitigar la regresión mientras queda pendiente corregir la causa estadística original.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T151542Z_C18_provocar.txt

docs/bitacora/lab7/evidencia/casos/20261213T151650Z_C18_entender.txt

docs/bitacora/lab7/evidencia/casos/20261213T151905Z_C18_diagnosticar.txt

docs/bitacora/lab7/evidencia/casos/20261213T152210Z_C18_solucionar.txt

## Entrada 50 — C18: Validar la recuperación mediante SPM

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C18 validar
== Caso C18 ★ · El plan bueno no se pierde: SQL Plan Management
>> 6.5/C18_spm/validar.sql  ->  salidas/C18_validar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF FEEDBACK OFF

RESULTADO
--------------------------------------------------------------------------------------------------------------
OK    Hay una línea base ACEPTADA y ACTIVA para el informe
OK    El informe de la aplicación se ejecuta con la línea base
OK    Y eso SIN tocar las estadísticas del martes (ESTADO sigue sin histograma: NONE)
OK    Lecturas por ejecución con SPM: 248 frente a 5227 del plan del martes
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T152620Z_C18_validar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación y cálculo de las mejoras experimentales.

- **Dónde lo usé (parte, script o pregunta):** Parte F del Laboratorio 7. Caso C18: Validar.

- **Propósito (para qué lo necesitaba):** Interpretar las cuatro validaciones oficiales, comprobar la utilización efectiva de la SQL Plan Baseline, cuantificar la recuperación del rendimiento y distinguir la mitigación de la regresión de la corrección de su causa estadística.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Se ha comprobado que las cuatro validaciones oficiales han resultado satisfactorias. La SQL Plan Baseline está aceptada y habilitada, y el informe la utiliza efectivamente. Las lecturas lógicas por ejecución han disminuido de 5.227 a 248, lo que supone una reducción del 95,26 %, sin modificar las estadísticas del martes. También he podido verificar que el histograma de ESTADO continúa ausente, por lo que SPM ha permitido mitigar la regresión sin corregir todavía su causa estadística.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencias relacionadas:

docs/bitacora/lab7/evidencia/casos/20261213T151542Z_C18_provocar.txt

docs/bitacora/lab7/evidencia/casos/20261213T151905Z_C18_diagnosticar.txt

docs/bitacora/lab7/evidencia/casos/20261213T152210Z_C18_solucionar.txt

docs/bitacora/lab7/evidencia/casos/20261213T152620Z_C18_validar.txt

## Entrada 51 — C18: Observar y evolución de planes mediante SPM

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ caso C18 observar
== Caso C18 ★ · El plan bueno no se pierde: SQL Plan Management
>> 6.5/C18_spm/observar.sql  ->  salidas/C18_observar.txt

SYS@FREE> ALTER SESSION SET CONTAINER = FREEPDB1;

Session altered.

SYS@FREE> SET ECHO OFF
== El optimizador quería el recorrido completo: lo guarda en la historia del plan, NO aceptado ==

PLAN_NAME                        ENA ACC ORIGIN
-------------------------------- --- --- --------------------------
SQL_PLAN_0a27u7nan424ba00b9863   YES YES MANUAL-LOAD-FROM-AWR
SQL_PLAN_0a27u7nan424b95a18d93   YES NO  AUTO-CAPTURE

2 rows selected.

== Evolución: Oracle ejecuta los dos planes, los compara y acepta el nuevo SOLO si es mejor ==

PL/SQL procedure successfully completed.

GENERAL INFORMATION SECTION
---------------------------------------------------------------------------------------------

 Task Information:
 ---------------------------------------------
 Task Name            : TASK_203
 Task Owner           : SYS
 Execution Name       : EXEC_184
 Execution Type       : SPM EVOLVE
 Scope                : COMPREHENSIVE
 Status               : COMPLETED
 Started              : 12/13/2026 15:28:08
 Finished             : 12/13/2026 15:28:08
 Last Updated         : 12/13/2026 15:28:08
 Global Time Limit    : 2147483646
 Per-Plan Time Limit  : UNUSED
 Number of Errors     : 0
---------------------------------------------------------------------------------------------

DETAILS SECTION
---------------------------------------------------------------------------------------------
 Object ID          : 2
 Test Plan Name     : SQL_PLAN_0a27u7nan424b95a18d93
 Base Plan Name     : SQL_PLAN_0a27u7nan424ba00b9863
 SQL Handle         : SQL_0508fa3d1542088b
 Parsing Schema     : T6_APP
 Test Plan Creator  : T6_APP
 SQL Text           : SELECT /* t6_c18_pendientes */ COUNT(*), SUM(importe),
                    MAX(fecha_pedido) FROM t6.pedido WHERE estado = 'P'

FINDINGS SECTION
---------------------------------------------------------------------------------------------

Findings (1):
-----------------------------
 1. The plan was verified in 0.14000 seconds. It failed the benefit criterion
    because its verified performance was 0.12952 times worse than that of the
    baseline plan.

---------------------------------------------------------------------------------------------

1 row selected.

PLAN_NAME                        ENA ACC ORIGIN
-------------------------------- --- --- --------------------------
SQL_PLAN_0a27u7nan424ba00b9863   YES YES MANUAL-LOAD-FROM-AWR
SQL_PLAN_0a27u7nan424b95a18d93   YES NO  AUTO-CAPTURE

2 rows selected.

== Lo que debes retener ==
1. SPM no adivina el mejor plan: protege el plan PROBADO. Un plan nuevo entra como no aceptado y espera su evolución.
2. Fuentes de planes: caché de cursores (t6 spm cargar SQL_ID), AWR (LOAD_PLANS_FROM_AWR) o un SQL Tuning Set.
3. La sentencia la debe analizar la cuenta de la aplicación: con SYS la evolución falla (ORA-16963).
4. La causa sigue ahí (las preferencias SIZE 1): SPM da tiempo, pero el DBA arregla también las estadísticas (C13, RB-2).
5. Variante de examen: «el plan cambió tras un parche»: DBA_HIST_SQLSTAT por PLAN_HASH_VALUE y SPM (playbook PB-3).
   evidencia: docs/bitacora/lab7/evidencia/casos/20261213T152808Z_C18_observar.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica. Consulta pedagógica de interpretación.

- **Dónde lo usé (parte, script o pregunta):** Parte F del Laboratorio 7. Caso C18: Observar.

- **Propósito (para qué lo necesitaba):** Comprender el proceso de evolución de planes, interpretar los resultados de la tarea SPM EVOLVE, diferenciar un plan capturado de un plan aceptado, comprender la importancia del esquema de análisis de la aplicación y determinar las actuaciones preventivas pendientes tras mitigar la regresión.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Se ha comprobado que SPM conserva dos planes para la misma sentencia, aunque solamente el plan eficiente del lunes está aceptado. La tarea de evolución TASK_203 ha finalizado correctamente y sin errores, utilizando T6_APP como esquema de análisis. El plan candidato se ha evaluado en 0,14 segundos y no ha superado el criterio de beneficio, por lo que permanece sin aceptar. La intervención protege el plan probado frente a regresiones, aunque sigue pendiente corregir la preferencia de recogida de estadísticas que provocó la desaparición del histograma.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):** No aplica a la ejecución de código recibido de IA. Evidencias del laboratorio consultadas:

docs/bitacora/lab7/evidencia/casos/20261213T151542Z_C18_provocar.txt

docs/bitacora/lab7/evidencia/casos/20261213T151650Z_C18_entender.txt

docs/bitacora/lab7/evidencia/casos/20261213T151905Z_C18_diagnosticar.txt

docs/bitacora/lab7/evidencia/casos/20261213T152210Z_C18_solucionar.txt

docs/bitacora/lab7/evidencia/casos/20261213T152620Z_C18_validar.txt

docs/bitacora/lab7/evidencia/casos/20261213T152808Z_C18_observar.txt

## Entrada 52 — INC-606: Interpretación del ticket y diagnóstico inicial

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ incidente INC-606 romper
incidente INC-606 pistas
== INC-606 · romper · alumno E021 · semilla 21

Session altered.

Roto: la búsqueda por código postal (versión V2, la buena) ya no va como ayer.
   evidencia: docs/bitacora/lab7/evidencia/incidentes/20261213T153953Z_INC-606_romper.txt
   Roto. Lee el ticket:  incidente INC-606 pistas
# INC-606 · «La búsqueda por código postal va lenta y nadie ha desplegado nada»

**Ticket (Atención al cliente, 11:30):** «La pantalla de pedidos por código postal vuelve a ir lenta, como en el INC-604.
Desarrollo jura que sigue en producción la V2.»

**La búsqueda:** `t6.app.buscar_cp_v2(:cp)` (marca `t6_cp_v2` en el SQL). Pruébala con la aplicación:
`ESTUDIANTE` no importa aquí; basta con `caso C17 solucionar` o llamar a `buscar_cp_v2` desde T6_APP.

**Por dónde empezar:** playbook **PB-2 · Una consulta va lenta** y runbook **RB-3 · Índices con red**.
Herramientas: `t6 top 5 gets t6_cp`, `t6 plan SQL_ID`, `t6 indices PEDIDO`. Casos: **C07**, **C14**, **C17**.

**Lo que se comprueba al verificar:** que el índice está utilizable y visible y que la V2 vuelve a usarlo.
Anota en la bitácora qué estado encontraste (cambia según tu semilla) y con qué vista lo viste.
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

```bash
t6 indices PEDIDO
t6 top 5 gets t6_cp
incidente INC-606 verificar
```

- **Dónde lo usé (parte, script o pregunta):** Parte G del Laboratorio 7. Incidente personalizado INC-606. Alumno E021, semilla 21. Playbook PB-2. Runbook RB-3.

- **Propósito (para qué lo necesitaba):** Interpretar el ticket del incidente, formular hipótesis sobre el estado del índice y seleccionar las herramientas necesarias para identificar la causa raíz antes de realizar modificaciones.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Interpretar el ticket de INC-606 y comprobar que la búsqueda afectada corresponde a la versión V2. Antes de modificar la base de datos, se deberá consultar el estado y la visibilidad de los índices de PEDIDO mediante t6 indices. Se empleará t6 top para identificar las sentencias relacionadas con la búsqueda por código postal y ejecutaré la verificación inicial para conocer qué condiciones no se cumplen. Con estas evidencias podré determinar el arreglo mínimo necesario.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencia inicial: docs/bitacora/lab7/evidencia/incidentes/20261213T153953Z_INC-606_romper.txt

Evidencias históricas de referencia:

docs/bitacora/lab7/evidencia/casos/20261213T150916Z_C17_validar.txt

docs/bitacora/lab7/evidencia/casos/20261213T151154Z_C17_observar.txt

Pendiente de incorporar las evidencias del diagnóstico.

## Entrada 53 — INC-606: Identificación de la causa raíz

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ t6 indices PEDIDO
t6 top 5 gets t6_cp
incidente INC-606 verificar
== 1 · Índices de T6.PEDIDO ==

INDEX_NAME           COLUMNAS                       STATUS     VISIBLE   LEAF_BLOCKS DISTINCT_KEYS CLUSTERING_FACTOR CF PARECE
-------------------- ------------------------------ ---------- --------- ----------- ------------- ----------------- ------------
IX_T6_C14_PEND       ESTADO, CANAL, FECHA_PEDIDO    VALID      VISIBLE          3305       1000000             26665 INTERMEDIO
IX_T6_PED_CLIENTE    ID_CLIENTE                     VALID      VISIBLE          2216        100816            999041 A FILAS
IX_T6_PED_CP         CODIGO_POSTAL                  VALID      INVISIBLE        2370         11000            991398 A FILAS
IX_T6_PED_ESTADO     ESTADO                         VALID      VISIBLE          1814             4             10065 A BLOQUES
IX_T6_PED_FECHA      FECHA_PEDIDO                   VALID      VISIBLE          2653        999424              5220 A BLOQUES
PK_T6_PEDIDO         ID_PEDIDO                      VALID      VISIBLE          2088       1000000              5220 A BLOQUES
== 2 · Redundancia: índices cuyas columnas son el principio de otro índice ==

REDUNDANTE           COLUMNAS                       CUBIERTO_POR
-------------------- ------------------------------ --------------------
IX_T6_PED_ESTADO     ESTADO                         IX_T6_C14_PEND
== 3 · Uso registrado (DBA_INDEX_USAGE) ==

INDEX_NAME              ACCESOS EJECUCIONES LAST_USED
-------------------- ---------- ----------- -------------------
IX_T6_PED_CP              34109       34111 2026-12-13 15:14:11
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
== Top 5 sentencias por gets (filtro: t6_cp) ==
-- Siguiente paso: «t6 plan SQL_ID» para ver el plan real de la que más pesa.
== INC-606 · verificar · alumno E021 · semilla 21
OK    Incidente INC-606 roto para E021 (semilla 21) el 2026-12-13 15:39 · modo de rotura INVISIBLE
FALLO IX_T6_PED_CP: VALID y INVISIBLE
FALLO La V2 de la aplicación vuelve a usar IX_T6_PED_CP
FALLO Lecturas por búsqueda: 5296
   evidencia: docs/bitacora/lab7/evidencia/incidentes/20261213T154033Z_INC-606_verificar.txt
!! Aún hay comprobaciones en FALLO: sigue el playbook
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

Diagnóstico complementario:

```bash
t6 top 5 gets t6_cp
t6 plan 53mx77snb43uw
ls -lt docs/bitacora/lab7/evidencia/herramientas/ | head -10
```

Arreglo mínimo propuesto, pendiente de ejecutar:

```sql
ALTER INDEX T6.IX_T6_PED_CP VISIBLE;
```

- **Dónde lo usé (parte, script o pregunta):** Parte G del Laboratorio 7. Incidente INC-606. Alumno E021, semilla 21.

- **Propósito (para qué lo necesitaba):** Interpretar el estado y la visibilidad del índice, identificar la causa raíz del incidente, cuantificar el trabajo lógico de la búsqueda defectuosa y elegir una intervención que no requiera reconstruir el índice ni modificar la aplicación.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Se ha identificado mediante la herramienta de índices que IX_T6_PED_CP está en estado VALID, pero tiene la propiedad INVISIBLE. La verificación inicial confirma que esta es la variante de avería correspondiente a mi semilla 21 y que la búsqueda realiza 5.296 lecturas lógicas. La solución propuesta consiste en cambiar exclusivamente la visibilidad del índice mediante ALTER INDEX, sin reconstruirlo ni modificar el código de la aplicación. Antes de ejecutar la reparación, intentaré recuperar el plan defectuoso para documentar el método de acceso utilizado.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencias relacionadas:

docs/bitacora/lab7/evidencia/incidentes/20261213T153953Z_INC-606_romper.txt

docs/bitacora/lab7/evidencia/incidentes/20261213T154033Z_INC-606_verificar.txt

docs/bitacora/lab7/evidencia/casos/20261213T151154Z_C17_observar.txt

Pendiente de incorporar las rutas de las herramientas de diagnóstico y de la ejecución del arreglo.


## Entrada 54 — INC-606: Confirmación del diagnóstico y arreglo mínimo

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ t6 top 5 gets t6_cp
t6 plan 53mx77snb43uw
== Top 5 sentencias por gets (filtro: t6_cp) ==

SQL_ID         PLAN_HASH       EJEC SEG_TOTAL    MS_EJEC  GETS_EJEC FILAS_EJEC TEXTO
------------- ---------- ---------- --------- ---------- ---------- ---------- ------------------------------------------
53mx77snb43uw 2571571058         20       0.4       19.3       5296          1 SELECT /*+ t6_cp_v2 */ COUNT(*), SUM(IMPOR
9gs99b73q45h6  339219083          1       0.0       20.7        516          1 SELECT CASE WHEN COUNT(*) > 0 THEN 'OK ' E
83td54pfwcqz1 1001747286          1       0.0        6.9         12          1 SELECT CASE WHEN MAX(buffer_gets / executi
-- Siguiente paso: «t6 plan SQL_ID» para ver el plan real de la que más pesa.
== 1 · Hijos del cursor 53mx77snb43uw ==

      HIJO  PLAN_HASH       EJEC    MS_EJEC  GETS_EJEC BSEN BAWR
---------- ---------- ---------- ---------- ---------- ---- ----
BASELINE
--------------------------------------------------------------------------------------------------------------------------------
         0 2571571058         20       19.3       5296 Y    N

== 2 · Plan real (ALLSTATS LAST) con predicados y variables de enlace observadas ==

PLAN_TABLE_OUTPUT
---------------------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  53mx77snb43uw, child number 0
-------------------------------------
SELECT /*+ t6_cp_v2 */ COUNT(*), SUM(IMPORTE) FROM T6.PEDIDO WHERE
CODIGO_POSTAL = :B1

Plan hash value: 2571571058

-----------------------------------------------------------
| Id  | Operation          | Name   | E-Rows | Cost (%CPU)|
-----------------------------------------------------------
|   0 | SELECT STATEMENT   |        |        |  1447 (100)|
|   1 |  SORT AGGREGATE    |        |      1 |            |
|*  2 |   TABLE ACCESS FULL| PEDIDO |     91 |  1447   (1)|
-----------------------------------------------------------

Peeked Binds (identified by position):
--------------------------------------

   1 - (VARCHAR2(30), CSID=873): '30038'

Predicate Information (identified by operation id):
---------------------------------------------------

   2 - filter("CODIGO_POSTAL"=:B1)

== 3 · Historia del plan en AWR (si la sentencia llegó a una instantánea) ==

   SNAP_ID  PLAN_HASH       EJEC    MS_EJEC  GETS_EJEC
---------- ---------- ---------- ---------- ----------
        49 2982358210      34151        0.3         93
-- ¿Dos plan_hash distintos para el mismo SQL_ID? El plan ha cambiado: playbook PB-3.
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ ls -lt docs/bitacora/lab7/evidencia/herramientas/ | head -10
total 60
-rw-r--r-- 1 juan_carlos juan_carlos 2013 Dec 13 16:44 20261213T154454Z_t6-plan.txt
-rw-r--r-- 1 juan_carlos juan_carlos  862 Dec 13 16:44 20261213T154454Z_t6-top.txt
-rw-r--r-- 1 juan_carlos juan_carlos  288 Dec 13 16:40 20261213T154032Z_t6-top.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2303 Dec 13 16:40 20261213T154032Z_t6-indices.txt
-rw-r--r-- 1 juan_carlos juan_carlos  384 Dec 13 16:12 20261213T151205Z_t6-fra.txt
-rw-r--r-- 1 juan_carlos juan_carlos  658 Dec 13 16:11 20261213T151159Z_t6-base.txt
-rw-r--r-- 1 juan_carlos juan_carlos  658 Dec 13 16:09 20261213T150916Z_t6-base.txt
-rw-r--r-- 1 juan_carlos juan_carlos  384 Dec 13 16:07 20261213T150710Z_t6-fra.txt
-rw-r--r-- 1 juan_carlos juan_carlos  546 Dec 13 15:30 20261213T143008Z_t6-base.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

Comprobación de la sesión:

```sql
SHOW USER
SHOW CON_NAME
```

Cambio de contenedor:

```sql
ALTER SESSION SET CONTAINER = FREEPDB1;
```

Registro y ejecución del arreglo:

```sql
SPOOL /tmp/E021_INC-606_arreglo.txt

PROMPT == INC-606 - E021 - Arreglo minimo ==

SELECT SYSTIMESTAMP AS momento FROM dual;

SELECT dbid, name FROM v$database;

SELECT index_name, status, visibility
FROM dba_indexes
WHERE owner = 'T6'
  AND index_name = 'IX_T6_PED_CP';

ALTER INDEX T6.IX_T6_PED_CP VISIBLE;

SELECT index_name, status, visibility
FROM dba_indexes
WHERE owner = 'T6'
  AND index_name = 'IX_T6_PED_CP';

SPOOL OFF
```

Recuperación de la evidencia:

```bash
archivo="docs/bitacora/lab7/evidencia/incidentes/$(date -u +%Y%m%dT%H%M%SZ)_INC-606_arreglo.txt"

docker cp oralab-26ai:/tmp/E021_INC-606_arreglo.txt "$archivo"

chmod 644 "$archivo"

echo "$archivo"
cat "$archivo"
sha256sum "$archivo"
```

Verificación posterior:

```bash
incidente INC-606 verificar
t6 plan 53mx77snb43uw
```

- **Dónde lo usé (parte, script o pregunta):** Parte G del Laboratorio 7. Incidente personalizado INC-606. Alumno E021, semilla 21. Playbook PB-2 — Una consulta va lenta.
Runbook RB-3 — Índices con red.
Terminal 1 para la recuperación de evidencias y la verificación. Terminal 2 para el arreglo SQL.

- **Propósito (para qué lo necesitaba):** Confirmar la regresión del plan de ejecución, descartar una conversión implícita de tipos, recuperar la visibilidad del índice mediante una intervención mínima y conservar una evidencia de los comandos ejecutados.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Se ha podido recuperar el plan defectuoso de la versión V2 y se ha verificado que realiza un Full Table Scan, aunque la variable de enlace es VARCHAR2 y no existe conversión implícita sobre la columna CODIGO_POSTAL. Mediante AWR he localizado el plan eficiente anterior en la instantánea 49. La causa raíz es que IX_T6_PED_CP está en estado VALID, pero tiene la propiedad INVISIBLE.

Se ha utilizado SPOOL para registrar la intervención, SYSTIMESTAMP para identificar el momento de ejecución y V$DATABASE para identificar la base de datos. La primera consulta a DBA_INDEXES permite comprobar el estado inicial del índice. Mediante ALTER INDEX he recuperado su visibilidad y, con la segunda consulta, he comprobado que permanece válido. Posteriormente he recuperado el archivo generado dentro del contenedor mediante docker cp, he establecido sus permisos y he calculado su SHA-256 para preservar su integridad.

Finalmente, la verificación oficial confirma que la aplicación vuelve a utilizar el índice y que las lecturas disminuyen de 5.296 a 101 por ejecución, sin necesidad de reconstruir el índice ni modificar el código de la aplicación.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencias del diagnóstico:

docs/bitacora/lab7/evidencia/herramientas/20261213T154032Z_t6-indices.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T154032Z_t6-top.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T154454Z_t6-top.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T154454Z_t6-plan.txt

Evidencia de la generación del incidente: docs/bitacora/lab7/evidencia/incidentes/20261213T153953Z_INC-606_romper.txt

Verificación anterior al arreglo: docs/bitacora/lab7/evidencia/incidentes/20261213T154033Z_INC-606_verificar.txt

Evidencia manual de la intervención SQL: docs/bitacora/lab7/evidencia/incidentes/20261213T154743Z_INC-606_arreglo.txt

SHA-256 de la evidencia manual: 4abca71e780ddb9023d07ef777302e4f1b4a9268d24a6cc93e5481d13bd6c0e2

Verificación posterior al arreglo: docs/bitacora/lab7/evidencia/incidentes/20261213T154749Z_INC-606_verificar.txt

Resultado de la intervención:

- Índice antes: VALID e INVISIBLE.
- Índice después: VALID y VISIBLE.
- Plan anterior: 2571571058.
- Plan recuperado: 2982358210.
- Lecturas anteriores: 5296 por ejecución.
- Lecturas posteriores: 101 por ejecución.
- Tiempo medio anterior: 19,3 ms.
- Tiempo medio posterior: 0,4 ms.
- Verificación oficial: 4 OK, 0 FALLO.


## Entrada 55 — INC-606: Verificación del arreglo y análisis de resultados

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
==================== PROMPT 1 ====================

15:47:11 E021 SYS@FREE> SPOOL /tmp/E021_INC-606_arreglo.txt

PROMPT == INC-606 - E021 - Arreglo minimo ==

SELECT SYSTIMESTAMP AS momento FROM dual;

SELECT dbid, name FROM v$database;

SELECT index_name, status, visibility
FROM dba_indexes
WHERE owner = 'T6'
  AND index_name = 'IX_T6_PED_CP';

ALTER INDEX T6.IX_T6_PED_CP VISIBLE;

SELECT index_name, status, visibility
FROM dba_indexes
WHERE owner = 'T6'
  AND index_name = 'IX_T6_PED_CP';

SPOOL OFF15:47:12 E021 SYS@FREE> 15:47:12 E021 SYS@FREE> == INC-606 - E021 - Arreglo minimo ==
15:47:12 E021 SYS@FREE> 15:47:12 E021 SYS@FREE>
MOMENTO
---------------------------------------------------------------------------
13-DEC-26 03.47.12.992079 PM +00:00

1 row selected.

15:47:12 E021 SYS@FREE> 15:47:12 E021 SYS@FREE>
      DBID NAME
---------- ---------
1509902213 FREE

1 row selected.

15:47:12 E021 SYS@FREE> 15:47:12 E021 SYS@FREE> 15:47:12   2  15:47:12   3  15:47:12   4
INDEX_NAME                                                                                            STATUS   VISIBILIT
-------------------------------------------------------------------------------------------------------------------------------- -------- ---------
IX_T6_PED_CP                                                                                          VALID     INVISIBLE

1 row selected.

15:47:13 E021 SYS@FREE> 15:47:13 E021 SYS@FREE>
Index altered.

15:47:13 E021 SYS@FREE> 15:47:13 E021 SYS@FREE> 15:47:13   2  15:47:13   3  15:47:13   4
INDEX_NAME                                                                                            STATUS   VISIBILIT
-------------------------------------------------------------------------------------------------------------------------------- -------- ---------
IX_T6_PED_CP                                                                                          VALID     VISIBLE

1 row selected.

==================== PROMPT 2 ====================

juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ archivo="docs/bitacora/lab7/evidencia/incidentes/$(date -u +%Y%m%dT%H%M%SZ)_INC-606_arreglo.txt"

docker cp oralab-26ai:/tmp/E021_INC-606_arreglo.txt "$archivo"

chmod 644 "$archivo"

echo "$archivo"
cat "$archivo"
sha256sum "$archivo"
Successfully copied 3.36kB (transferred 5.12kB) to /home/juan_carlos/oracle-database-lab/docs/bitacora/lab7/evidencia/incidentes/20261213T154743Z_INC-606_arreglo.txt
docs/bitacora/lab7/evidencia/incidentes/20261213T154743Z_INC-606_arreglo.txt
15:47:12 E021 SYS@FREE>
15:47:12 E021 SYS@FREE> PROMPT == INC-606 - E021 - Arreglo minimo ==
== INC-606 - E021 - Arreglo minimo ==
15:47:12 E021 SYS@FREE>
15:47:12 E021 SYS@FREE> SELECT SYSTIMESTAMP AS momento FROM dual;

MOMENTO                                                                                               
---------------------------------------------------------------------------                           
13-DEC-26 03.47.12.992079 PM +00:00                                                                   

1 row selected.

15:47:12 E021 SYS@FREE>
15:47:12 E021 SYS@FREE> SELECT dbid, name FROM v$database;

      DBID NAME                                                                                       
---------- ---------                                                                                  
1509902213 FREE                                                                                       

1 row selected.

15:47:12 E021 SYS@FREE>
15:47:12 E021 SYS@FREE> SELECT index_name, status, visibility
15:47:12   2  FROM dba_indexes
15:47:12   3  WHERE owner = 'T6'
15:47:12   4    AND index_name = 'IX_T6_PED_CP';

INDEX_NAME                                                                                                                       STATUS   VISIBILIT
-------------------------------------------------------------------------------------------------------------------------------- -------- ---------
IX_T6_PED_CP                                                                                                                     VALID    INVISIBLE

1 row selected.

15:47:13 E021 SYS@FREE>
15:47:13 E021 SYS@FREE> ALTER INDEX T6.IX_T6_PED_CP VISIBLE;

Index altered.

15:47:13 E021 SYS@FREE>
15:47:13 E021 SYS@FREE> SELECT index_name, status, visibility
15:47:13   2  FROM dba_indexes
15:47:13   3  WHERE owner = 'T6'
15:47:13   4    AND index_name = 'IX_T6_PED_CP';

INDEX_NAME                                                                                                                       STATUS   VISIBILIT
-------------------------------------------------------------------------------------------------------------------------------- -------- ---------
IX_T6_PED_CP                                                                                                                     VALID    VISIBLE

1 row selected.

15:47:13 E021 SYS@FREE>
15:47:13 E021 SYS@FREE> SPOOL OFF
4abca71e780ddb9023d07ef777302e4f1b4a9268d24a6cc93e5481d13bd6c0e2  docs/bitacora/lab7/evidencia/incidentes/20261213T154743Z_INC-606_arreglo.txt
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ incidente INC-606 verificar
t6 plan 53mx77snb43uw
== INC-606 · verificar · alumno E021 · semilla 21
OK    Incidente INC-606 roto para E021 (semilla 21) el 2026-12-13 15:39 · modo de rotura INVISIBLE
OK    IX_T6_PED_CP: VALID y VISIBLE
OK    La V2 de la aplicación vuelve a usar IX_T6_PED_CP
OK    Lecturas por búsqueda: 101
   evidencia: docs/bitacora/lab7/evidencia/incidentes/20261213T154749Z_INC-606_verificar.txt
== 1 · Hijos del cursor 53mx77snb43uw ==

      HIJO  PLAN_HASH       EJEC    MS_EJEC  GETS_EJEC BSEN BAWR
---------- ---------- ---------- ---------- ---------- ---- ----
BASELINE
--------------------------------------------------------------------------------------------------------------------------------
         0 2982358210         20        0.4        101 Y    N

== 2 · Plan real (ALLSTATS LAST) con predicados y variables de enlace observadas ==

PLAN_TABLE_OUTPUT
---------------------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  53mx77snb43uw, child number 0
-------------------------------------
SELECT /*+ t6_cp_v2 */ COUNT(*), SUM(IMPORTE) FROM T6.PEDIDO WHERE
CODIGO_POSTAL = :B1

Plan hash value: 2982358210

-----------------------------------------------------------------------------------
| Id  | Operation                            | Name         | E-Rows | Cost (%CPU)|
-----------------------------------------------------------------------------------
|   0 | SELECT STATEMENT                     |              |        |    94 (100)|
|   1 |  SORT AGGREGATE                      |              |      1 |            |
|   2 |   TABLE ACCESS BY INDEX ROWID BATCHED| PEDIDO       |     91 |    94   (0)|
|*  3 |    INDEX RANGE SCAN                  | IX_T6_PED_CP |     91 |     3   (0)|
-----------------------------------------------------------------------------------

Peeked Binds (identified by position):
--------------------------------------

   1 - (VARCHAR2(30), CSID=873): '30038'

Predicate Information (identified by operation id):
---------------------------------------------------

   3 - access("CODIGO_POSTAL"=:B1)

== 3 · Historia del plan en AWR (si la sentencia llegó a una instantánea) ==

   SNAP_ID  PLAN_HASH       EJEC    MS_EJEC  GETS_EJEC
---------- ---------- ---------- ---------- ----------
        49 2982358210      34151        0.3         93
-- ¿Dos plan_hash distintos para el mismo SQL_ID? El plan ha cambiado: playbook PB-3.
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):** No aplica como nuevo código correctivo. Se ha interpretado el resultado de los comandos recibidos y documentados en la entrada 54.

- **Dónde lo usé (parte, script o pregunta):** Parte G del Laboratorio 7. Incidente personalizado INC-606. Alumno E021, semilla 21.
Verificación del arreglo y preparación del postmortem.

- **Propósito (para qué lo necesitaba):** Comprobar el resultado de la intervención, interpretar la recuperación del plan eficiente, cuantificar las mejoras de rendimiento y estudiar las medidas preventivas para evitar una regresión similar en el futuro.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Verificar que la modificación de la visibilidad ha recuperado el funcionamiento de la búsqueda por código postal. El índice permanece válido y vuelve a aparecer en el plan mediante INDEX RANGE SCAN. El SQL_ID no cambia, pero se recupera el plan 2982358210. Las lecturas por ejecución disminuyen de 5.296 a 101 y el tiempo medio de 19,3 a 0,4 milisegundos. La verificación oficial presenta cuatro resultados OK. La intervención demuestra que no era necesario reconstruir el índice ni modificar la aplicación.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencias relacionadas con la interpretación:

docs/bitacora/lab7/evidencia/incidentes/20261213T153953Z_INC-606_romper.txt

docs/bitacora/lab7/evidencia/incidentes/20261213T154033Z_INC-606_verificar.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T154454Z_t6-plan.txt

docs/bitacora/lab7/evidencia/incidentes/20261213T154743Z_INC-606_arreglo.txt

docs/bitacora/lab7/evidencia/incidentes/20261213T154749Z_INC-606_verificar.txt

SHA-256 de la evidencia manual:

4abca71e780ddb9023d07ef777302e4f1b4a9268d24a6cc93e5481d13bd6c0e2

Resultado: 4 comprobaciones OK.


## Entrada 56 — INC-607: Interpretación del ticket y diagnóstico inicial

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ ls -lt docs/bitacora/lab7/evidencia/herramientas/ | head -5
total 64
-rw-r--r-- 1 juan_carlos juan_carlos 2265 Dec 13 16:47 20261213T154750Z_t6-plan.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2013 Dec 13 16:44 20261213T154454Z_t6-plan.txt
-rw-r--r-- 1 juan_carlos juan_carlos  862 Dec 13 16:44 20261213T154454Z_t6-top.txt
-rw-r--r-- 1 juan_carlos juan_carlos  288 Dec 13 16:40 20261213T154032Z_t6-top.txt
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ incidente INC-607 romper
incidente INC-607 pistas
== INC-607 · romper · alumno E021 · semilla 21
Roto: el historial de pedidos del cliente (módulo atencion_cliente) ya no va como ayer.
   evidencia: docs/bitacora/lab7/evidencia/incidentes/20261213T155535Z_INC-607_romper.txt
   Roto. Lee el ticket:  incidente INC-607 pistas
# INC-607 · «El historial del cliente es lento aunque su índice está bien»

**Ticket (Atención al cliente, 16:05):** «Abrir el historial de un cliente tarda. Hemos mirado el índice de ID_CLIENTE
y está perfecto: VALID, VISIBLE y con estadísticas.»

**El SQL de la aplicación (cuenta T6_APP):**
`SELECT /* t6_inc607_historial */ COUNT(*), SUM(p.importe) FROM t6.pedido p WHERE p.id_cliente = :c`

**Por dónde empezar:** playbook **PB-3 · El plan cambió** y runbook **RB-4 · SPM**.
Herramientas: `t6 plan SQL_ID` (mira la sección Note), `t6 spm lista inc607`. Caso que lo prepara: **C18**.

**Lo que se comprueba al verificar:** que la aplicación vuelve a usar el índice y que no queda ningún plan fijado
peor que el del optimizador. Explica en la bitácora por qué el índice «perfecto» no bastaba.
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

```bash
t6 indices PEDIDO
t6 spm lista inc607
incidente INC-607 verificar
t6 top 5 gets inc607
```

- **Dónde lo usé (parte, script o pregunta):** Parte G del Laboratorio 7. Incidente personalizado INC-607. Alumno E021, semilla 21. Playbook PB-3 — El plan cambió. Runbook RB-4 — SPM. Terminal 1 de Ubuntu.

- **Propósito (para qué lo necesitaba):** Interpretar el ticket del incidente, comprobar el estado del índice asociado a ID_CLIENTE, identificar posibles SQL Plan Baselines que condicionen la selección del plan y obtener las métricas iniciales antes de intervenir.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Interpretar el ticket de INC-607 y he planteado como hipótesis que la consulta podría estar utilizando un plan ineficiente condicionado por SQL Plan Management. Mediante t6 indices comprobaré que el índice de ID_CLIENTE está válido y visible. Con t6 spm lista se identificarán las líneas base SQL asociadas al incidente y sus propiedades. La verificación inicial permitirá cuantificar la avería, mientras que t6 top facilitará la identificación del SQL_ID y las lecturas lógicas de la consulta. No modificaré ninguna línea base hasta determinar la causa raíz.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Evidencia inicial del incidente: docs/bitacora/lab7/evidencia/incidentes/20261213T155535Z_INC-607_romper.txt

Evidencias históricas consultadas:

docs/bitacora/lab7/evidencia/casos/20261213T152210Z_C18_solucionar.txt

docs/bitacora/lab7/evidencia/casos/20261213T152620Z_C18_validar.txt

docs/bitacora/lab7/evidencia/casos/20261213T152808Z_C18_observar.txt

Evidencia localizada para el cierre de INC-606:

docs/bitacora/lab7/evidencia/herramientas/20261213T154750Z_t6-plan.txt

Pendiente de incorporar las evidencias del diagnóstico inicial de INC-607.


## Entrada 57 — INC-607: Diagnóstico de una SQL Plan Baseline fija

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ t6 indices PEDIDO
t6 spm lista inc607
incidente INC-607 verificar
t6 top 5 gets inc607
== 1 · Índices de T6.PEDIDO ==

INDEX_NAME           COLUMNAS                       STATUS     VISIBLE   LEAF_BLOCKS DISTINCT_KEYS CLUSTERING_FACTOR CF PARECE
-------------------- ------------------------------ ---------- --------- ----------- ------------- ----------------- ------------
IX_T6_C14_PEND       ESTADO, CANAL, FECHA_PEDIDO    VALID      VISIBLE          3305       1000000             26665 INTERMEDIO
IX_T6_PED_CLIENTE    ID_CLIENTE                     VALID      VISIBLE          2216        100816            999041 A FILAS
IX_T6_PED_CP         CODIGO_POSTAL                  VALID      VISIBLE          2370         11000            991398 A FILAS
IX_T6_PED_ESTADO     ESTADO                         VALID      VISIBLE          1814             4             10065 A BLOQUES
IX_T6_PED_FECHA      FECHA_PEDIDO                   VALID      VISIBLE          2653        999424              5220 A BLOQUES
PK_T6_PEDIDO         ID_PEDIDO                      VALID      VISIBLE          2088       1000000              5220 A BLOQUES
== 2 · Redundancia: índices cuyas columnas son el principio de otro índice ==

REDUNDANTE           COLUMNAS                       CUBIERTO_POR
-------------------- ------------------------------ --------------------
IX_T6_PED_ESTADO     ESTADO                         IX_T6_C14_PEND
== 3 · Uso registrado (DBA_INDEX_USAGE) ==

INDEX_NAME              ACCESOS EJECUCIONES LAST_USED
-------------------- ---------- ----------- -------------------
IX_T6_PED_CP              34109       34111 2026-12-13 15:14:11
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
== Líneas base ==

SQL_HANDLE           PLAN_NAME                        ENA ACC FIX ORIGIN                       TEXTO
-------------------- -------------------------------- --- --- --- ---------------------------- ----------------------------------
SQL_68ec219200df8fe9 SQL_PLAN_6jv11k80dz3z995a18d93   YES YES YES MANUAL-LOAD-FROM-CURSOR-CACH SELECT /* t6_inc607_historial */ C
                                                                  E

== INC-607 · verificar · alumno E021 · semilla 21
OK    Incidente INC-607 roto para E021 (semilla 21) el 2026-12-13 15:55 · línea base FIXED de recorrido completo; cliente de prueba 3037
FALLO No queda ninguna línea base FIXED activa para el historial
FALLO El historial del cliente 3037 usa un índice por ID_CLIENTE
FALLO Lecturas por historial (media de 3, incluye el primer análisis; el recorrido completo pasa de 5 000): 5982
   evidencia: docs/bitacora/lab7/evidencia/incidentes/20261213T155620Z_INC-607_verificar.txt
!! Aún hay comprobaciones en FALLO: sigue el playbook
== Top 5 sentencias por gets (filtro: inc607) ==

SQL_ID         PLAN_HASH       EJEC SEG_TOTAL    MS_EJEC  GETS_EJEC FILAS_EJEC TEXTO
------------- ---------- ---------- --------- ---------- ---------- ---------- ------------------------------------------
1d7bj2bmw7j1c 2571571058          3       0.1       28.1       5982          1 SELECT /* t6_inc607_historial */ COUNT(*),
9n40brmn38yn4 1393464357          1       0.0       32.4       1820          1 SELECT sql_handle, plan_name, enabled, acc
73pva9us05mtq 2074120404          1       0.1       68.7        457          1 SELECT CASE WHEN COUNT(*) > 0 THEN 'OK ' E
b2fx4fz2phr0p 2766673618          1       0.0        4.1         83          1 SELECT CASE WHEN COUNT(*) = 0 THEN 'OK ' E
3actj6522jztx 1001747286          1       0.0        6.5         10          1 SELECT CASE WHEN MIN(buffer_gets / executi
-- Siguiente paso: «t6 plan SQL_ID» para ver el plan real de la que más pesa.
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

```bash
t6 plan 1d7bj2bmw7j1c
ls -lt docs/bitacora/lab7/evidencia/herramientas/ | head -8
```

- **Dónde lo usé (parte, script o pregunta):** Parte G del Laboratorio 7. Incidente personalizado INC-607. Alumno E021, semilla 21. Playbook PB-3 — El plan cambió. Runbook RB-4 — SPM. Terminal 1 de Ubuntu.

- **Propósito (para qué lo necesitaba):** Interpretar las propiedades de la línea base asociada a la consulta del historial, cuantificar el rendimiento defectuoso y comprobar si SQL Plan Management está condicionando la selección de un plan ineficiente, pese a que el índice de ID_CLIENTE permanece válido y visible.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Comprobar que IX_T6_PED_CLIENTE permanece válido y visible, por lo que el incidente no presenta la misma causa que INC-606. La herramienta t6 spm lista muestra una línea base habilitada, aceptada y fijada para la consulta del historial. La verificación inicial indica que la búsqueda del cliente 3037 realiza 5.982 lecturas por ejecución. Mediante t6 top he identificado el SQL_ID y el plan hash defectuoso. La empleará t6 plan para confirmar la utilización de la línea base y comprobar el método de acceso antes de aplicar una intervención reversible mediante SPM.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Generación del incidente: docs/bitacora/lab7/evidencia/incidentes/20261213T155535Z_INC-607_romper.txt
Verificación inicial: docs/bitacora/lab7/evidencia/incidentes/20261213T155620Z_INC-607_verificar.txt

Resultado inicial:

- Cliente de prueba: 3037.
- Índice: IX_T6_PED_CLIENTE.
- Estado: VALID y VISIBLE.
- SQL_ID: 1d7bj2bmw7j1c.
- Plan hash: 2571571058.
- SQL_HANDLE: SQL_68ec219200df8fe9.
- PLAN_NAME: SQL_PLAN_6jv11k80dz3z995a18d93.
- ENABLED: YES.
- ACCEPTED: YES.
- FIXED: YES.
- Ejecuciones: 3.
- Lecturas por ejecución: 5982.
- Tiempo medio: 28,1 ms.
- Verificación: 1 OK y 3 FALLO.

Pendiente de incorporar las rutas exactas de las evidencias generadas mediante las herramientas t6.


## Entrada 58 — INC-607: Confirmación de la causa raíz y deshabilitación selectiva mediante SPM

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ t6 plan 1d7bj2bmw7j1c
ls -lt docs/bitacora/lab7/evidencia/herramientas/ | head -8
== 1 · Hijos del cursor 1d7bj2bmw7j1c ==

      HIJO  PLAN_HASH       EJEC    MS_EJEC  GETS_EJEC BSEN BAWR
---------- ---------- ---------- ---------- ---------- ---- ----
BASELINE
--------------------------------------------------------------------------------------------------------------------------------
         0 2571571058          3       28.1       5982 Y    N
SQL_PLAN_6jv11k80dz3z995a18d93

== 2 · Plan real (ALLSTATS LAST) con predicados y variables de enlace observadas ==

PLAN_TABLE_OUTPUT
---------------------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  1d7bj2bmw7j1c, child number 0
-------------------------------------
SELECT /* t6_inc607_historial */ COUNT(*), SUM(p.importe) FROM
t6.pedido p WHERE p.id_cliente = :c

Plan hash value: 2571571058

-----------------------------------------------------------
| Id  | Operation          | Name   | E-Rows | Cost (%CPU)|
-----------------------------------------------------------
|   0 | SELECT STATEMENT   |        |        |  1445 (100)|
|   1 |  SORT AGGREGATE    |        |      1 |            |
|*  2 |   TABLE ACCESS FULL| PEDIDO |     10 |  1445   (1)|
-----------------------------------------------------------

Peeked Binds (identified by position):
--------------------------------------

   1 - (NUMBER): 3037

Predicate Information (identified by operation id):
---------------------------------------------------

   2 - filter("P"."ID_CLIENTE"=:C)

== 3 · Historia del plan en AWR (si la sentencia llegó a una instantánea) ==

   SNAP_ID  PLAN_HASH       EJEC    MS_EJEC  GETS_EJEC
---------- ---------- ---------- ---------- ----------
        52 2571571058          3       28.1       5982
        47 2571571058          3       28.1       5982
-- ¿Dos plan_hash distintos para el mismo SQL_ID? El plan ha cambiado: playbook PB-3.
total 80
-rw-r--r-- 1 juan_carlos juan_carlos 2092 Dec 13 17:02 20261213T160251Z_t6-plan.txt
-rw-r--r-- 1 juan_carlos juan_carlos 1107 Dec 13 16:56 20261213T155621Z_t6-top.txt
-rw-r--r-- 1 juan_carlos juan_carlos  609 Dec 13 16:56 20261213T155620Z_t6-spm.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2303 Dec 13 16:56 20261213T155619Z_t6-indices.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2265 Dec 13 16:47 20261213T154750Z_t6-plan.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2013 Dec 13 16:44 20261213T154454Z_t6-plan.txt
-rw-r--r-- 1 juan_carlos juan_carlos  862 Dec 13 16:44 20261213T154454Z_t6-top.txt
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

Comprobación de la sesión:

```sql
SHOW USER
SHOW CON_NAME
```

Registro y ejecución de la intervención:

```sql
SET LINESIZE 200
SET PAGESIZE 100
SET SERVEROUTPUT ON

SPOOL /tmp/E021_INC-607_arreglo.txt

PROMPT == INC-607 - E021 - Arreglo minimo mediante SPM ==

SHOW USER
SHOW CON_NAME

SELECT SYSTIMESTAMP AS momento FROM dual;

SELECT dbid, name FROM v$database;

COLUMN sql_handle FORMAT A25
COLUMN plan_name FORMAT A35

PROMPT == Estado anterior de la linea base ==

SELECT sql_handle, plan_name, enabled, accepted, fixed
FROM dba_sql_plan_baselines
WHERE sql_handle = 'SQL_68ec219200df8fe9';

PROMPT == Deshabilitar exclusivamente el plan problematico ==

DECLARE
    n PLS_INTEGER;
BEGIN
    n := DBMS_SPM.ALTER_SQL_PLAN_BASELINE(
        sql_handle      => 'SQL_68ec219200df8fe9',
        plan_name       => 'SQL_PLAN_6jv11k80dz3z995a18d93',
        attribute_name  => 'ENABLED',
        attribute_value => 'NO'
    );

    DBMS_OUTPUT.PUT_LINE('Planes modificados: ' || n);
END;
/

PROMPT == Estado posterior de la linea base ==

SELECT sql_handle, plan_name, enabled, accepted, fixed
FROM dba_sql_plan_baselines
WHERE sql_handle = 'SQL_68ec219200df8fe9';

SPOOL OFF
```

Recuperación de la evidencia:

```bash
archivo="docs/bitacora/lab7/evidencia/incidentes/$(date -u +%Y%m%dT%H%M%SZ)_INC-607_arreglo.txt"

docker cp oralab-26ai:/tmp/E021_INC-607_arreglo.txt "$archivo"

chmod 644 "$archivo"

echo "$archivo"
cat "$archivo"
sha256sum "$archivo"
```

Verificación posterior:

```bash
incidente INC-607 verificar
t6 plan 1d7bj2bmw7j1c
t6 spm lista inc607
```

- **Dónde lo usé (parte, script o pregunta):** Parte G del Laboratorio 7. Incidente personalizado INC-607. Alumno E021, semilla 21. Playbook PB-3 — El plan cambió. Runbook RB-4 — SPM. 
Terminal 1 para recuperar las evidencias y verificar el resultado. Terminal 2 para la intervención SQL y PL/SQL.

- **Propósito (para qué lo necesitaba):** Confirmar que la línea base fija está asociada al cursor que realiza el recorrido completo, deshabilitar exclusivamente el plan problemático, conservar la posibilidad de revertir la intervención y comprobar si el optimizador recupera el acceso eficiente mediante el índice existente.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Se ha podido comprobar que el cursor de la consulta del historial utiliza una línea base fija que impone un recorrido completo de PEDIDO, aunque el índice de ID_CLIENTE está disponible y el optimizador estima diez filas. Para corregirlo utilizaré DBMS_SPM.ALTER_SQL_PLAN_BASELINE, identificando exactamente el SQL_HANDLE y el PLAN_NAME afectados. Modificaré únicamente el atributo ENABLED a NO, conservando el plan almacenado y evitando afectar a otras consultas. Las consultas a DBA_SQL_PLAN_BASELINES permitirán comparar los atributos anteriores y posteriores. La variable n recogerá el número de planes modificados y DBMS_OUTPUT mostrará el resultado. Finalmente, se registrará la intervención mediante SPOOL y comprobaré si la aplicación recupera el acceso mediante índice.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Generación del incidente: docs/bitacora/lab7/evidencia/incidentes/20261213T155535Z_INC-607_romper.txt

Verificación inicial: docs/bitacora/lab7/evidencia/incidentes/20261213T155620Z_INC-607_verificar.txt

Diagnóstico del índice: docs/bitacora/lab7/evidencia/herramientas/20261213T155619Z_t6-indices.txt

Diagnóstico de SQL Plan Management: docs/bitacora/lab7/evidencia/herramientas/20261213T155620Z_t6-spm.txt

Identificación de la sentencia: docs/bitacora/lab7/evidencia/herramientas/20261213T155621Z_t6-top.txt

Plan real e histórico AWR: docs/bitacora/lab7/evidencia/herramientas/20261213T160251Z_t6-plan.txt

Resultados anteriores a la intervención:

- Cliente de prueba: 3037.
- SQL_ID: 1d7bj2bmw7j1c.
- Plan hash: 2571571058.
- Método de acceso: TABLE ACCESS FULL.
- Coste estimado: 1445.
- E-Rows: 10.
- Tipo de variable bind: NUMBER.
- Lecturas por ejecución: 5982.
- Tiempo medio: 28,1 ms.
- Baseline asociada: SQL_PLAN_6jv11k80dz3z995a18d93.
- ENABLED: YES.
- ACCEPTED: YES.
- FIXED: YES.

Pendiente de incorporar la evidencia de la intervención y los resultados de la verificación posterior.


## Entrada 59 — INC-607: Recuperación de la sesión, verificación del arreglo y análisis de resultados

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
==================== PROMPT 1 ====================

juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ archivo="docs/bitacora/lab7/evidencia/incidentes/$(date -u +%Y%m%dT%H%M%SZ)_INC-607_arreglo.txt"

docker cp oralab-26ai:/tmp/E021_INC-607_arreglo.txt "$archivo"

chmod 644 "$archivo"

echo "$archivo"
cat "$archivo"
sha256sum "$archivo"
Error response from daemon: Could not find the file /tmp/E021_INC-607_arreglo.txt in container oralab-26ai
chmod: cannot access 'docs/bitacora/lab7/evidencia/incidentes/20261213T161003Z_INC-607_arreglo.txt': No such file or directory
docs/bitacora/lab7/evidencia/incidentes/20261213T161003Z_INC-607_arreglo.txt
cat: docs/bitacora/lab7/evidencia/incidentes/20261213T161003Z_INC-607_arreglo.txt: No such file or directory
sha256sum: docs/bitacora/lab7/evidencia/incidentes/20261213T161003Z_INC-607_arreglo.txt: No such file or directory
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ incidente INC-607 verificar
t6 plan 1d7bj2bmw7j1c
t6 spm lista inc607
== INC-607 · verificar · alumno E021 · semilla 21
OK    Incidente INC-607 roto para E021 (semilla 21) el 2026-12-13 15:55 · línea base FIXED de recorrido completo; cliente de prueba 3037
FALLO No queda ninguna línea base FIXED activa para el historial
FALLO El historial del cliente 3037 usa un índice por ID_CLIENTE
FALLO Lecturas por historial (media de 3, incluye el primer análisis; el recorrido completo pasa de 5 000): 6117
   evidencia: docs/bitacora/lab7/evidencia/incidentes/20261213T161008Z_INC-607_verificar.txt
!! Aún hay comprobaciones en FALLO: sigue el playbook
== 1 · Hijos del cursor 1d7bj2bmw7j1c ==

      HIJO  PLAN_HASH       EJEC    MS_EJEC  GETS_EJEC BSEN BAWR
---------- ---------- ---------- ---------- ---------- ---- ----
BASELINE
--------------------------------------------------------------------------------------------------------------------------------
         0 2571571058          3       23.1       6117 Y    N
SQL_PLAN_6jv11k80dz3z995a18d93

== 2 · Plan real (ALLSTATS LAST) con predicados y variables de enlace observadas ==

PLAN_TABLE_OUTPUT
---------------------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  1d7bj2bmw7j1c, child number 0
-------------------------------------
SELECT /* t6_inc607_historial */ COUNT(*), SUM(p.importe) FROM
t6.pedido p WHERE p.id_cliente = :c

Plan hash value: 2571571058

-----------------------------------------------------------
| Id  | Operation          | Name   | E-Rows | Cost (%CPU)|
-----------------------------------------------------------
|   0 | SELECT STATEMENT   |        |        |  1445 (100)|
|   1 |  SORT AGGREGATE    |        |      1 |            |
|*  2 |   TABLE ACCESS FULL| PEDIDO |     10 |  1445   (1)|
-----------------------------------------------------------

Peeked Binds (identified by position):
--------------------------------------

   1 - (NUMBER): 3037

Predicate Information (identified by operation id):
---------------------------------------------------

   2 - filter("P"."ID_CLIENTE"=:C)

== 3 · Historia del plan en AWR (si la sentencia llegó a una instantánea) ==

   SNAP_ID  PLAN_HASH       EJEC    MS_EJEC  GETS_EJEC
---------- ---------- ---------- ---------- ----------
        52 2571571058          3       28.1       5982
        47 2571571058          3       28.1       5982
-- ¿Dos plan_hash distintos para el mismo SQL_ID? El plan ha cambiado: playbook PB-3.
== Líneas base ==

SQL_HANDLE           PLAN_NAME                        ENA ACC FIX ORIGIN                       TEXTO
-------------------- -------------------------------- --- --- --- ---------------------------- ----------------------------------
SQL_68ec219200df8fe9 SQL_PLAN_6jv11k80dz3z995a18d93   YES YES YES MANUAL-LOAD-FROM-CURSOR-CACH SELECT /* t6_inc607_historial */ C
                                                                  E


==================== PROMPT 2 ====================

Me está haciendo esta tontería y no sé como salir de ella "15:47:13 E021 SYS@FREE> 15:47:13 E021 SYS@FREE>
15:47:13 E021 SYS@FREE> DELETE SCREEN
16:11:20   2  CLEAR SCREEN
16:11:27   3  CLEAN SCREEN
16:11:30   4  ^C"


==================== PROMPT 3 ====================

SELECT index_name, status, visibility
FROM dba_indexes
WHERE owner = 'T6'
  AND index_name = 'IX_T6_PED_CP';

SPOOL OFF15:47:12 E021 SYS@FREE> 15:47:12 E021 SYS@FREE> == INC-606 - E021 - Arreglo minimo ==
15:47:12 E021 SYS@FREE> 15:47:12 E021 SYS@FREE>
MOMENTO
---------------------------------------------------------------------------
13-DEC-26 03.47.12.992079 PM +00:00

1 row selected.

15:47:12 E021 SYS@FREE> 15:47:12 E021 SYS@FREE>
      DBID NAME
---------- ---------
1509902213 FREE

1 row selected.

15:47:12 E021 SYS@FREE> 15:47:12 E021 SYS@FREE> 15:47:12   2  15:47:12   3  15:47:12   4
INDEX_NAME                                                                                            STATUS   VISIBILIT
-------------------------------------------------------------------------------------------------------------------------------- -------- ---------
IX_T6_PED_CP                                                                                          VALID     INVISIBLE

1 row selected.

15:47:13 E021 SYS@FREE> 15:47:13 E021 SYS@FREE>
Index altered.

15:47:13 E021 SYS@FREE> 15:47:13 E021 SYS@FREE> 15:47:13   2  15:47:13   3  15:47:13   4
INDEX_NAME                                                                                            STATUS   VISIBILIT
-------------------------------------------------------------------------------------------------------------------------------- -------- ---------
IX_T6_PED_CP                                                                                          VALID     VISIBLE

1 row selected.

15:47:13 E021 SYS@FREE>
15:47:13 E021 SYS@FREE> DELETE SCREEN
16:11:20   2  CLEAR SCREEN
16:11:27   3  CLEAN SCREEN
16:11:30   4  ^C.

16:12:16 E021 SYS@FREE> CLEAR SCREEN
16:12:42 E021 SYS@FREE> SHOW USER
SHOW CON_NAMEUSER is "SYS"
16:12:54 E021 SYS@FREE>

CON_NAME
------------------------------
FREEPDB1
16:12:55 E021 SYS@FREE> SET LINESIZE 200
SET PAGESIZE 100
SET SERVEROUTPUT ON

SPOOL /tmp/E021_INC-607_arreglo.txt

PROMPT == INC-607 - E021 - Arreglo minimo mediante SPM ==

SHOW USER
SHOW CON_NAME

SELECT SYSTIMESTAMP AS momento FROM dual;

SELECT dbid, name FROM v$database;

COLUMN sql_handle FORMAT A25
COLUMN plan_name FORMAT A35

PROMPT == Estado anterior de la linea base ==

SELECT sql_handle, plan_name, enabled, accepted, fixed
FROM dba_sql_plan_baselines
WHERE sql_handle = 'SQL_68ec219200df8fe9';

PROMPT == Deshabilitar exclusivamente el plan problematico ==

DECLARE
    n PLS_INTEGER;
BEGIN
    n := DBMS_SPM.ALTER_SQL_PLAN_BASELINE(
        sql_handle      => 'SQL_68ec219200df8fe9',
        plan_name       => 'SQL_PLAN_6jv11k80dz3z995a18d93',
        attribute_name  => 'ENABLED',
        attribute_value => 'NO'
    );

    DBMS_OUTPUT.PUT_LINE('Planes modificados: ' || n);
END;
/

PROMPT == Estado posterior de la linea base ==

SELECT sql_handle, plan_name, enabled, accepted, fixed
FROM dba_sql_plan_baselines
WHERE sql_handle = 'SQL_68ec219200df8fe9';

SPOOL OFF16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> == INC-607 - E021 - Arreglo minimo mediante SPM ==
16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> USER is "SYS"
16:13:00 E021 SYS@FREE>
CON_NAME
------------------------------
FREEPDB1
16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE>
MOMENTO
---------------------------------------------------------------------------
13-DEC-26 04.13.00.670695 PM +00:00

1 row selected.

16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE>
      DBID NAME
---------- ---------
1509902213 FREE

1 row selected.

16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> == Estado anterior de la linea base ==
16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> 16:13:00   2  16:13:00   3
SQL_HANDLE                PLAN_NAME                           ENA ACC FIX
------------------------- ----------------------------------- --- --- ---
SQL_68ec219200df8fe9      SQL_PLAN_6jv11k80dz3z995a18d93      YES YES YES

1 row selected.

16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> == Deshabilitar exclusivamente el plan problematico ==
16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> 16:13:00   2  16:13:00   3  16:13:00   4  16:13:00   5  16:13:00   6  16:13:00   7  16:13:00   8  16:13:00   9  16:13:00  10  16:13:00  11  16:13:00  12  16:13:00  13  Planes modificados: 1

PL/SQL procedure successfully completed.

16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> == Estado posterior de la linea base ==
16:13:00 E021 SYS@FREE> 16:13:00 E021 SYS@FREE> 16:13:00   2  16:13:00   3
SQL_HANDLE                PLAN_NAME                           ENA ACC FIX
------------------------- ----------------------------------- --- --- ---
SQL_68ec219200df8fe9      SQL_PLAN_6jv11k80dz3z995a18d93      NO  YES YES

1 row selected.


==================== PROMPT 4 ====================

juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ archivo="docs/bitacora/lab7/evidencia/incidentes/$(date -u +%Y%m%dT%H%M%SZ)_INC-607_arreglo.txt"

docker exec oralab-26ai ls -l /tmp/E021_INC-607_arreglo.txt &&
docker cp oralab-26ai:/tmp/E021_INC-607_arreglo.txt "$archivo" &&
chmod 644 "$archivo" &&
echo "$archivo" &&
cat "$archivo" &&
sha256sum "$archivo"
-rw-r--r-- 1 oracle oinstall 5356 Dec 13 16:13 /tmp/E021_INC-607_arreglo.txt
Successfully copied 5.36kB (transferred 7.17kB) to /home/juan_carlos/oracle-database-lab/docs/bitacora/lab7/evidencia/incidentes/20261213T161550Z_INC-607_arreglo.txt
docs/bitacora/lab7/evidencia/incidentes/20261213T161550Z_INC-607_arreglo.txt
16:13:00 E021 SYS@FREE>
16:13:00 E021 SYS@FREE> PROMPT == INC-607 - E021 - Arreglo minimo mediante SPM ==
== INC-607 - E021 - Arreglo minimo mediante SPM ==
16:13:00 E021 SYS@FREE>
16:13:00 E021 SYS@FREE> SHOW USER
USER is "SYS"
16:13:00 E021 SYS@FREE> SHOW CON_NAME

CON_NAME                                                                                              
------------------------------                                                                        
FREEPDB1                                                                                              
16:13:00 E021 SYS@FREE>
16:13:00 E021 SYS@FREE> SELECT SYSTIMESTAMP AS momento FROM dual;

MOMENTO                                                                                               
---------------------------------------------------------------------------                           
13-DEC-26 04.13.00.670695 PM +00:00                                                                   

1 row selected.

16:13:00 E021 SYS@FREE>
16:13:00 E021 SYS@FREE> SELECT dbid, name FROM v$database;

      DBID NAME                                                                                       
---------- ---------                                                                                  
1509902213 FREE                                                                                       

1 row selected.

16:13:00 E021 SYS@FREE>
16:13:00 E021 SYS@FREE> COLUMN sql_handle FORMAT A25
16:13:00 E021 SYS@FREE> COLUMN plan_name FORMAT A35
16:13:00 E021 SYS@FREE>
16:13:00 E021 SYS@FREE> PROMPT == Estado anterior de la linea base ==
== Estado anterior de la linea base ==
16:13:00 E021 SYS@FREE>
16:13:00 E021 SYS@FREE> SELECT sql_handle, plan_name, enabled, accepted, fixed
16:13:00   2  FROM dba_sql_plan_baselines
16:13:00   3  WHERE sql_handle = 'SQL_68ec219200df8fe9';

SQL_HANDLE                PLAN_NAME                           ENA ACC FIX                             
------------------------- ----------------------------------- --- --- ---                             
SQL_68ec219200df8fe9      SQL_PLAN_6jv11k80dz3z995a18d93      YES YES YES                             

1 row selected.

16:13:00 E021 SYS@FREE>
16:13:00 E021 SYS@FREE> PROMPT == Deshabilitar exclusivamente el plan problematico ==
== Deshabilitar exclusivamente el plan problematico ==
16:13:00 E021 SYS@FREE>
16:13:00 E021 SYS@FREE> DECLARE
16:13:00   2      n PLS_INTEGER;
16:13:00   3  BEGIN
16:13:00   4      n := DBMS_SPM.ALTER_SQL_PLAN_BASELINE(
16:13:00   5          sql_handle      => 'SQL_68ec219200df8fe9',
16:13:00   6          plan_name       => 'SQL_PLAN_6jv11k80dz3z995a18d93',
16:13:00   7          attribute_name  => 'ENABLED',
16:13:00   8          attribute_value => 'NO'
16:13:00   9      );
16:13:00  10
16:13:00  11      DBMS_OUTPUT.PUT_LINE('Planes modificados: ' || n);
16:13:00  12  END;
16:13:00  13  /
Planes modificados: 1                                                                                 

PL/SQL procedure successfully completed.

16:13:00 E021 SYS@FREE>
16:13:00 E021 SYS@FREE> PROMPT == Estado posterior de la linea base ==
== Estado posterior de la linea base ==
16:13:00 E021 SYS@FREE>
16:13:00 E021 SYS@FREE> SELECT sql_handle, plan_name, enabled, accepted, fixed
16:13:00   2  FROM dba_sql_plan_baselines
16:13:00   3  WHERE sql_handle = 'SQL_68ec219200df8fe9';

SQL_HANDLE                PLAN_NAME                           ENA ACC FIX                             
------------------------- ----------------------------------- --- --- ---                             
SQL_68ec219200df8fe9      SQL_PLAN_6jv11k80dz3z995a18d93      NO  YES YES                             

1 row selected.

16:13:00 E021 SYS@FREE>
16:13:00 E021 SYS@FREE> SPOOL OFF
1119fb56543a1c452a856ec2df886f49c07f36d0efde15fa06d7293f921e9063  docs/bitacora/lab7/evidencia/incidentes/20261213T161550Z_INC-607_arreglo.txt
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ incidente INC-607 verificar
t6 plan 1d7bj2bmw7j1c
t6 spm lista inc607
== INC-607 · verificar · alumno E021 · semilla 21
OK    Incidente INC-607 roto para E021 (semilla 21) el 2026-12-13 15:55 · línea base FIXED de recorrido completo; cliente de prueba 3037
OK    No queda ninguna línea base FIXED activa para el historial
OK    El historial del cliente 3037 usa un índice por ID_CLIENTE
OK    Lecturas por historial (media de 3, incluye el primer análisis; el recorrido completo pasa de 5 000): 774
   evidencia: docs/bitacora/lab7/evidencia/incidentes/20261213T161602Z_INC-607_verificar.txt
== 1 · Hijos del cursor 1d7bj2bmw7j1c ==

      HIJO  PLAN_HASH       EJEC    MS_EJEC  GETS_EJEC BSEN BAWR
---------- ---------- ---------- ---------- ---------- ---- ----
BASELINE
--------------------------------------------------------------------------------------------------------------------------------
         0 3753295838          3       13.0        774 Y    N

== 2 · Plan real (ALLSTATS LAST) con predicados y variables de enlace observadas ==

PLAN_TABLE_OUTPUT
---------------------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  1d7bj2bmw7j1c, child number 0
-------------------------------------
SELECT /* t6_inc607_historial */ COUNT(*), SUM(p.importe) FROM
t6.pedido p WHERE p.id_cliente = :c

Plan hash value: 3753295838

----------------------------------------------------------------------------------------
| Id  | Operation                            | Name              | E-Rows | Cost (%CPU)|
----------------------------------------------------------------------------------------
|   0 | SELECT STATEMENT                     |                   |        |    13 (100)|
|   1 |  SORT AGGREGATE                      |                   |      1 |            |
|   2 |   TABLE ACCESS BY INDEX ROWID BATCHED| PEDIDO            |     10 |    13   (0)|
|*  3 |    INDEX RANGE SCAN                  | IX_T6_PED_CLIENTE |     10 |     3   (0)|
----------------------------------------------------------------------------------------

Peeked Binds (identified by position):
--------------------------------------

   1 - (NUMBER): 3037

Predicate Information (identified by operation id):
---------------------------------------------------

   3 - access("P"."ID_CLIENTE"=:C)

== 3 · Historia del plan en AWR (si la sentencia llegó a una instantánea) ==

   SNAP_ID  PLAN_HASH       EJEC    MS_EJEC  GETS_EJEC
---------- ---------- ---------- ---------- ----------
        52 2571571058          3       28.1       5982
        47 2571571058          3       28.1       5982
-- ¿Dos plan_hash distintos para el mismo SQL_ID? El plan ha cambiado: playbook PB-3.
== Líneas base ==

SQL_HANDLE           PLAN_NAME                        ENA ACC FIX ORIGIN                       TEXTO
-------------------- -------------------------------- --- --- --- ---------------------------- ----------------------------------
SQL_68ec219200df8fe9 SQL_PLAN_6jv11k80dz3z995a18d93   NO  YES YES MANUAL-LOAD-FROM-CURSOR-CACH SELECT /* t6_inc607_historial */ C
                                                                  E

SQL_68ec219200df8fe9 SQL_PLAN_6jv11k80dz3z999fe06a2   YES NO  NO  AUTO-CAPTURE                 SELECT /* t6_inc607_historial */ C
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

Recuperación del prompt de SQL*Plus mediante Ctrl+C
y terminación de la introducción de la sentencia
con un punto en una línea independiente:

```sql
.
```

Comandos de limpieza recomendados:

```sql
CLEAR BUFFER
CLEAR SCREEN
```

Comprobación de la sesión:

```sql
SHOW USER
SHOW CON_NAME
```

El código de intervención mediante DBMS_SPM
es el documentado en la entrada 58.

Comprobación de la existencia del archivo SPOOL
y recuperación mediante una cadena de comandos
condicionados por el operador &&:

```bash
archivo="docs/bitacora/lab7/evidencia/incidentes/$(date -u +%Y%m%dT%H%M%SZ)_INC-607_arreglo.txt"

docker exec oralab-26ai ls -l /tmp/E021_INC-607_arreglo.txt &&
docker cp oralab-26ai:/tmp/E021_INC-607_arreglo.txt "$archivo" &&
chmod 644 "$archivo" &&
echo "$archivo" &&
cat "$archivo" &&
sha256sum "$archivo"
```

Verificación definitiva:

```bash
incidente INC-607 verificar
t6 plan 1d7bj2bmw7j1c
t6 spm lista inc607
```

- **Dónde lo usé (parte, script o pregunta):** Parte G del Laboratorio 7. Incidente personalizado INC-607.Alumno E021, semilla 21. Cliente de prueba 3037.

Terminal 1 para recuperar las evidencias y verificar el resultado.
Terminal 2 para recuperar la sesión y aplicar el arreglo mediante PL/SQL.

- **Propósito (para qué lo necesitaba):** Resolver la incidencia operativa de SQL*Plus, corregir el orden de ejecución de los comandos, recuperar la evidencia de la intervención, comprobar la deshabilitación selectiva del plan problemático y analizar la recuperación del rendimiento de la consulta.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Inicialmente se intentó recuperar el archivo de la intervención antes de ejecutar el arreglo, por lo que Docker no encontró el archivo SPOOL. La segunda verificación confirmó que la línea base continuaba activa.

Una vez comprobado que estaba conectado como SYS en FREEPDB1, ejecuté DBMS_SPM.ALTER_SQL_PLAN_BASELINE para deshabilitar exclusivamente el plan problemático. El procedimiento confirmó que se había modificado un único plan. Posteriormente utilicé el operador && para condicionar la recuperación del archivo al éxito de cada comando.

La verificación final demuestra que el optimizador vuelve a utilizar IX_T6_PED_CLIENTE. Las lecturas disminuyen de 5.982 a 774 y el tiempo medio de 28,1 a 13 milisegundos. La baseline defectuosa permanece almacenada, pero deshabilitada. También se observa un nuevo candidato capturado automáticamente, que todavía no está aceptado.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Generación del incidente: docs/bitacora/lab7/evidencia/incidentes/20261213T155535Z_INC-607_romper.txt

Primera verificación defectuosa: docs/bitacora/lab7/evidencia/incidentes/20261213T155620Z_INC-607_verificar.txt

Segunda verificación defectuosa: docs/bitacora/lab7/evidencia/incidentes/20261213T161008Z_INC-607_verificar.txt

Diagnóstico del índice: docs/bitacora/lab7/evidencia/herramientas/20261213T155619Z_t6-indices.txt

Diagnóstico de SPM: docs/bitacora/lab7/evidencia/herramientas/20261213T155620Z_t6-spm.txt

Identificación de la consulta: docs/bitacora/lab7/evidencia/herramientas/20261213T155621Z_t6-top.txt

Plan defectuoso e histórico AWR: docs/bitacora/lab7/evidencia/herramientas/20261213T160251Z_t6-plan.txt

Evidencia manual de la intervención: docs/bitacora/lab7/evidencia/incidentes/20261213T161550Z_INC-607_arreglo.txt

SHA-256 de la evidencia manual: 1119fb56543a1c452a856ec2df886f49c07f36d0efde15fa06d7293f921e9063

Verificación definitiva: docs/bitacora/lab7/evidencia/incidentes/20261213T161602Z_INC-607_verificar.txt

La recuperación del búfer de SQL*Plus y el intento fallido de copia están documentados en los prompts. No se generó un archivo independiente para estas incidencias operativas.

El primer intento de copia no creó el archivo 20261213T161003Z_INC-607_arreglo.txt.

Resultados:

- Fecha de intervención: 2026-12-13.
- Hora de intervención: 16:13:00 UTC.
- Usuario: SYS.
- Contenedor: FREEPDB1.
- DBID: 1509902213.
- Planes modificados: 1.
- ENABLED anterior: YES.
- ENABLED posterior: NO.
- ACCEPTED: YES.
- FIXED: YES.
- SQL_ID: 1d7bj2bmw7j1c.
- Plan defectuoso: 2571571058.
- Plan posterior: 3753295838.
- Primera medición: 5982 lecturas y 28,1 ms.
- Segunda medición: 6117 lecturas y 23,1 ms.
- Medición posterior: 774 lecturas y 13,0 ms.
- Coste estimado anterior: 1445.
- Coste estimado posterior: 13.
- Reducción de lecturas respecto a la primera medición: 87,06 %.
- Reducción del tiempo medio respecto a la primera medición: 53,74 %.
- Índice recuperado: IX_T6_PED_CLIENTE.
- Verificación oficial: 4 OK y 0 FALLO.

Nuevo candidato registrado automáticamente: SQL_PLAN_6jv11k80dz3z999fe06a2

- ENABLED: YES.
- ACCEPTED: NO.
- FIXED: NO.
- ORIGIN: AUTO-CAPTURE.

El cursor posterior al arreglo no presenta una SQL Plan Baseline asociada.

Pendiente de incorporar las rutas exactas de las últimas evidencias de las herramientas t6.



## Entrada 60 — INC-610: Interpretación del ticket y diagnóstico del entorno del optimizador

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ ls -lt docs/bitacora/lab7/evidencia/herramientas/ | head -10
total 96
-rw-r--r-- 1 juan_carlos juan_carlos  739 Dec 13 17:16 20261213T161602Z_t6-spm.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2353 Dec 13 17:16 20261213T161602Z_t6-plan.txt
-rw-r--r-- 1 juan_carlos juan_carlos  609 Dec 13 17:10 20261213T161008Z_t6-spm.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2092 Dec 13 17:10 20261213T161008Z_t6-plan.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2092 Dec 13 17:02 20261213T160251Z_t6-plan.txt
-rw-r--r-- 1 juan_carlos juan_carlos 1107 Dec 13 16:56 20261213T155621Z_t6-top.txt
-rw-r--r-- 1 juan_carlos juan_carlos  609 Dec 13 16:56 20261213T155620Z_t6-spm.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2303 Dec 13 16:56 20261213T155619Z_t6-indices.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2265 Dec 13 16:47 20261213T154750Z_t6-plan.txt
juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ incidente INC-610 romper
incidente INC-610 pistas
== INC-610 · romper · alumno E021 · semilla 21

Session altered.

Roto: varias pantallas de la web van lentas a la vez desde esta mañana.
   evidencia: docs/bitacora/lab7/evidencia/incidentes/20261213T162406Z_INC-610_romper.txt
   Roto. Lee el ticket:  incidente INC-610 pistas
# INC-610 · «Muchas consultas cambiaron de plan a la vez en la PDB»

**Ticket (Operaciones, 10:00):** «No es una pantalla: son varias. La búsqueda por código postal, el panel de
pendientes... Todas a la vez, desde que vino ayer el consultor "a afinar la base".»

**Por dónde empezar:** playbook **PB-3 · El plan cambió** (cuando cambian MUCHOS planes a la vez, la causa es común:
un parámetro, unas estadísticas de sistema, una versión del optimizador). Herramientas: `t6 salud`, `t6 top`,
`t6 plan SQL_ID` con `+OUTLINE` en el formato, y las vistas de parámetros de la PDB (V$SYSTEM_PARAMETER, ISDEFAULT,
ISPDB_MODIFIABLE). Casos: **C07**, **C09**, **C17**.

**Lo que se comprueba al verificar:** que la PDB vuelve al valor por defecto (no basta con cambiarlo en tu sesión)
y que la V2 de la búsqueda por código postal vuelve a usar su índice.
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

Diagnóstico mediante las herramientas del kit:

```bash
t6 salud
incidente INC-610 verificar
t6 top 5 gets t6_cp
```

Comprobación de la sesión:

```sql
SHOW USER
SHOW CON_NAME
```

Consulta de los parámetros del sistema:

```sql
SET LINESIZE 220
SET PAGESIZE 100

COLUMN name FORMAT A40
COLUMN value FORMAT A35
COLUMN default_value FORMAT A35
COLUMN isdefault FORMAT A10
COLUMN ispdb_modifiable FORMAT A17
COLUMN issys_modifiable FORMAT A17

SELECT name,
       value,
       default_value,
       isdefault,
       ispdb_modifiable,
       issys_modifiable
FROM v$system_parameter
WHERE ispdb_modifiable = 'TRUE'
  AND isdefault = 'FALSE'
ORDER BY name;
```

- **Dónde lo usé (parte, script o pregunta):** Parte G del Laboratorio 7. Incidente personalizado INC-610. Alumno E021, semilla 21. Playbook PB-3 — El plan cambió. Runbook RB-1. Casos relacionados: C07, C09 y C17.
Terminal 1 para las herramientas del kit.
Terminal 2 para consultar los parámetros del sistema en FREEPDB1.

- **Propósito (para qué lo necesitaba):** Interpretar una regresión simultánea de varias consultas, investigar una posible causa común en el entorno del optimizador y localizar los parámetros modificables en una PDB que no utilizan su configuración predeterminada.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Interpretar el ticket de INC-610 y plantear como hipótesis que la regresión simultánea de varias consultas podía deberse a una modificación del entorno del optimizador.

Mediante t6 salud se ha podido examinar la situación general de la base de datos. Con incidente INC-610 verificar he identificado las condiciones que no se cumplen y mediante t6 top he localizado la sentencia afectada y sus métricas de rendimiento.

En SQL*Plus se ha comprobado que estaba conectado como SYS en FREEPDB1. Posteriormente, se ha podido consultar V$SYSTEM_PARAMETER para comparar los valores actuales de los parámetros con sus valores predeterminados.

La columna ISDEFAULT permite investigar si el parámetro está establecido como predeterminado, mientras que ISPDB_MODIFIABLE indica si puede modificarse dentro de una PDB. ISSYS_MODIFIABLE proporciona información sobre cómo puede modificarse a nivel de sistema.

La consulta inicial no permitió identificar el parámetro responsable debido a las condiciones de filtrado. Por ello, fue necesario ampliar el diagnóstico, tal como se documenta en la siguiente entrada. No he realizado modificaciones adicionales de la configuración durante esta fase.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Generación del incidente INC-610: docs/bitacora/lab7/evidencia/incidentes/20261213T162406Z_INC-610_romper.txt

Evidencias localizadas para el cierre de INC-607:

docs/bitacora/lab7/evidencia/herramientas/20261213T161008Z_t6-plan.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T161008Z_t6-spm.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T161602Z_t6-plan.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T161602Z_t6-spm.txt

Diagnóstico general de salud: docs/bitacora/lab7/evidencia/herramientas/20261213T162624Z_t6-salud.txt

Verificación inicial del incidente: docs/bitacora/lab7/evidencia/incidentes/20261213T162625Z_INC-610_verificar.txt

Identificación de las sentencias afectadas: docs/bitacora/lab7/evidencia/herramientas/20261213T162625Z_t6-top.txt

La consulta inicial a V$SYSTEM_PARAMETER se ejecutó correctamente, pero las condiciones de filtrado no permitieron identificar el parámetro responsable de la regresión.

No se generó un archivo SPOOL independiente para esta primera consulta.

Durante esta fase no se realizó ninguna modificación adicional de los parámetros del optimizador.


## Entrada 61 — INC-610: Identificación del parámetro responsable y diagnóstico complementario

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

```text
==================== PROMPT 1 ====================

16:26:33 E021 SYS@FREE> SHOW USER
SHOW CON_NAMEUSER is "SYS"
16:26:36 E021 SYS@FREE>

CON_NAME
------------------------------
FREEPDB1
16:26:43 E021 SYS@FREE> SET LINESIZE 220
SET PAGESIZE 100

COLUMN name FORMAT A40
COLUMN value FORMAT A35
COLUMN default_value FORMAT A35
COLUMN isdefault FORMAT A10
COLUMN ispdb_modifiable FORMAT A17
COLUMN issys_modifiable FORMAT A17

SELECT name,
       value,
       default_value,
       isdefault,
       ispdb_modifiable,
       issys_modifiable
FROM v$system_parameter
WHERE ispdb_modifiable = 'TRUE'
  AND isdefault = 'FALSE'
ORDER BY name;16:26:45 E021 SYS@FREE> 16:26:45 E021 SYS@FREE> 16:26:45 E021 SYS@FREE> 16:26:45 E021 SYS@FREE> 16:26:45 E021 SYS@FREE> 16:26:45 E021 SYS@FREE> 16:26:45 E021 SYS@FREE> 16:26:45 E021 SYS@FREE> 16:26:45 E021 SYS@FREE> 16:26:45   2  16:26:45   3  16:26:45   4  16:26:45   5  16:26:45   6  16:26:45   7  16:26:45   8  16:26:45   9  16:26:45  10

NAME                                     VALUE                               DEFAULT_VALUE            ISDEFAULT  ISPDB_MODIFIABLE  ISSYS_MODIFIABLE
---------------------------------------- ----------------------------------- ----------------------------------- ---------- ----------------- -----------------
fast_start_parallel_rollback             LOW                                 LOW                      FALSE       TRUE              IMMEDIATE
local_listener                                                                                        FALSE       TRUE              IMMEDIATE
nls_language                             AMERICAN                            AMERICAN                 FALSE       TRUE              FALSE
nls_territory                            AMERICA                             AMERICA                  FALSE       TRUE              FALSE
open_cursors                             300                                 50                       FALSE       TRUE              IMMEDIATE
pga_aggregate_target                     536870912                           0                        FALSE       TRUE              IMMEDIATE
sga_target                               0                                   0                        FALSE       TRUE              IMMEDIATE
spatial_vector_acceleration              TRUE                                TRUE                     FALSE       TRUE              IMMEDIATE
undo_tablespace                          UNDOTBS1                            NONE                     FALSE       TRUE              IMMEDIATE

9 rows selected.


==================== PROMPT 2 ====================

juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ t6 salud
incidente INC-610 verificar
t6 top 5 gets t6_cp
== 1 · Carga frente a capacidad: AAS por minuto (V$CON_SYSMETRIC_HISTORY) y CPU_COUNT ==

MINUT        AAS
----- ----------
16:21          0
16:22          0
16:23          0
16:24          0
16:25          0

SEMAFORO
----------------------------------------------------------------------------------------------------
VERDE    AAS máximo 0 con CPU_COUNT 2: hay holgura
== 2 · En qué se va el tiempo (ASH, muestras de 1 s de sesiones activas de esta PDB) ==

WAIT_CLASS     EVENTO                                     MUESTRAS    PCT
-------------- ---------------------------------------- ---------- ------
CPU            ON CPU                                            1  100.0
== 3 · Quién lo consume: SQL_ID y módulo con más muestras ==

SQL_ID        MODULE           ACTION           MUESTRAS    PCT TEXTO
------------- ---------------- -------------- ---------- ------ --------------------------------------------
89dnvny92hurh sqlplus@9facb78e                         1  100.0 SELECT COUNT(*) FROM DBA_TABLES WHERE OWNER
              8b70 (TNS V1-V3)

-- Siguiente paso: con el SQL_ID de arriba, «t6 plan SQL_ID» (playbook PB-2). Con esperas de una sola clase, PB-1 rama 2.
== INC-610 · verificar · alumno E021 · semilla 21
OK    Incidente INC-610 roto para E021 (semilla 21) el 2026-12-13 16:24 · optimizer_index_cost_adj = 4700 en FREEPDB1
FALLO optimizer_index_cost_adj de FREEPDB1 = 4700 (por defecto, 100)
FALLO No queda el valor guardado en el SPFILE de la PDB (se quitó con RESET)
FALLO La V2 de la búsqueda vuelve a usar IX_T6_PED_CP
   evidencia: docs/bitacora/lab7/evidencia/incidentes/20261213T162625Z_INC-610_verificar.txt
!! Aún hay comprobaciones en FALLO: sigue el playbook
== Top 5 sentencias por gets (filtro: t6_cp) ==

SQL_ID         PLAN_HASH       EJEC SEG_TOTAL    MS_EJEC  GETS_EJEC FILAS_EJEC TEXTO
------------- ---------- ---------- --------- ---------- ---------- ---------- ------------------------------------------
53mx77snb43uw 2571571058         20       0.4       20.5       5676          1 SELECT /*+ t6_cp_v2 */ COUNT(*), SUM(IMPOR
a2rmfm3zw61d0  339219083          1       0.0       20.2        517          1 SELECT CASE WHEN COUNT(*) > 0 THEN 'OK ' E
-- Siguiente paso: «t6 plan SQL_ID» para ver el plan real de la que más pesa.
```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

Ampliación de la consulta de parámetros, propuesta
tras observar las limitaciones del filtro ISDEFAULT:

```sql
SELECT name,
       value,
       default_value,
       isdefault,
       ispdb_modifiable,
       issys_modifiable
FROM v$system_parameter
WHERE name LIKE 'optimizer%'
   OR name IN (
       'cursor_sharing',
       'db_file_multiblock_read_count'
   )
ORDER BY name;
```

Recuperación del plan mediante las herramientas del kit:

```bash
t6 plan 53mx77snb43uw
ls -lt docs/bitacora/lab7/evidencia/herramientas/ | head -8
```

Diagnóstico complementario con registro SPOOL:

```sql
SET LINESIZE 220
SET PAGESIZE 100

SPOOL /tmp/E021_INC-610_diagnostico.txt

PROMPT == INC-610 - E021 - Diagnostico del optimizador ==

SHOW USER
SHOW CON_NAME

SELECT SYSTIMESTAMP AS momento FROM dual;

SELECT dbid, name FROM v$database;

PROMPT == Configuracion actual de la PDB ==

SELECT name,
       value,
       default_value,
       isdefault,
       ispdb_modifiable,
       issys_modifiable
FROM v$system_parameter
WHERE name = 'optimizer_index_cost_adj';

PROMPT == Configuracion persistente ==

SELECT sid, name, value, isspecified, con_id
FROM v$spparameter
WHERE name = 'optimizer_index_cost_adj';

PROMPT == Plan real con OUTLINE ==

SELECT plan_table_output
FROM TABLE(
    DBMS_XPLAN.DISPLAY_CURSOR(
        '53mx77snb43uw',
        0,
        'TYPICAL +PREDICATE +OUTLINE +PEEKED_BINDS'
    )
);

SPOOL OFF
```

Arreglo mínimo propuesto, todavía pendiente de ejecutar:

```sql
ALTER SYSTEM RESET optimizer_index_cost_adj SCOPE=BOTH;
```

Documentación oficial consultada por ChatGPT:

https://docs.oracle.com/en/database/oracle/oracle-database/26/sqlrf/ALTER-SYSTEM.html

https://docs.oracle.com/en/database/oracle/oracle-database/26/multi/create-cdb-adv.html

- **Dónde lo usé (parte, script o pregunta):** Parte G del Laboratorio 7. Incidente personalizado INC-610. Alumno E021, semilla 21. Playbook PB-3 — El plan cambió. Runbook RB-1.
Terminal 1 para las herramientas del kit. Terminal 2 para investigar la configuración del optimizador en FREEPDB1.

- **Propósito (para qué lo necesitaba):** Identificar el parámetro responsable de una regresión simultánea de consultas, estudiar las limitaciones de ISDEFAULT, comprobar la configuración efectiva y persistente, recuperar el plan defectuoso y seleccionar una intervención que restablezca la herencia del parámetro en la PDB.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** La primera consulta a V$SYSTEM_PARAMETER muestra el parámetro responsable debido a las condiciones de filtrado empleadas. La verificación oficial enseña que OPTIMIZER_INDEX_COST_ADJ tenía un valor de 4700 frente al predeterminado de 100.

Este parámetro modifica la valoración relativa de los accesos mediante índices, por lo que puede provocar que el optimizador prefiera recorridos completos. La versión V2 realiza 5.676 lecturas por búsqueda y presenta un tiempo medio de 20,5 milisegundos.

Utilizaré V$SYSTEM_PARAMETER para comprobar el valor efectivo, V$SPPARAMETER para investigar su persistencia y DBMS_XPLAN para examinar el plan real y su outline. El arreglo propuesto consiste en utilizar ALTER SYSTEM RESET con SCOPE=BOTH para eliminar la configuración específica de la PDB, en lugar de limitarme a establecer explícitamente el valor 100.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

Generación del incidente: docs/bitacora/lab7/evidencia/incidentes/20261213T162406Z_INC-610_romper.txt

Verificación inicial: docs/bitacora/lab7/evidencia/incidentes/20261213T162625Z_INC-610_verificar.txt

Evidencia histórica de referencia, correspondiente a INC-606 después de recuperar el índice: docs/bitacora/lab7/evidencia/herramientas/20261213T154750Z_t6-plan.txt

Resultados iniciales:

- Alumno: E021.
- Semilla: 21.
- Contenedor: FREEPDB1.
- Parámetro: optimizer_index_cost_adj.
- Valor alterado: 4700.
- Valor predeterminado: 100.
- Factor de ajuste relativo: 47.
- AAS máximo mostrado: 0.
- CPU_COUNT: 2.
- Semáforo: VERDE.
- Muestras ASH: 1.
- Evento: ON CPU.
- SQL_ID afectado: 53mx77snb43uw.
- Plan hash: 2571571058.
- Ejecuciones: 20.
- Lecturas por ejecución: 5676.
- Tiempo medio SQL: 20,5 ms.
- Verificación inicial: 1 OK y 3 FALLO.

La consulta inicial filtrada por ISDEFAULT no permitió localizar el parámetro responsable.
La salida de dicha consulta se conserva en el primer prompt.

Pendiente de recuperar las rutas exactas de t6 salud, t6 top y t6 plan, así como la evidencia SPOOL del diagnóstico complementario.

No se ha aplicado todavía el arreglo.

## Entrada 62 — INC-610: Confirmación mediante OUTLINE, restauración del parámetro y verificación definitiva

- **Herramienta:** ChatGPT

- **Prompt (literal, copiado tal cual):**

Se agrupan nueve intervenciones relacionadas, incluida la petición de recuperar la entrada 60. Se transcriben los mensajes visibles; los espacios de relleno de SQL*Plus pueden variar respecto al original. El sexto prompt incorpora íntegramente el texto del archivo adjunto.

```text
==================== PROMPT 1 ====================

juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ t6 plan 53mx77snb43uw
ls -lt docs/bitacora/lab7/evidencia/herramientas/ | head -8
== 1 · Hijos del cursor 53mx77snb43uw ==

      HIJO  PLAN_HASH       EJEC    MS_EJEC  GETS_EJEC BSEN BAWR
---------- ---------- ---------- ---------- ---------- ---- ----
BASELINE
--------------------------------------------------------------------------------------------------------------------------------
         0 2571571058         20       20.5       5676 Y    N

== 2 · Plan real (ALLSTATS LAST) con predicados y variables de enlace observadas ==

PLAN_TABLE_OUTPUT
---------------------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  53mx77snb43uw, child number 0
-------------------------------------
SELECT /*+ t6_cp_v2 */ COUNT(*), SUM(IMPORTE) FROM T6.PEDIDO WHERE
CODIGO_POSTAL = :B1

Plan hash value: 2571571058

-----------------------------------------------------------
| Id  | Operation          | Name   | E-Rows | Cost (%CPU)|
-----------------------------------------------------------
|   0 | SELECT STATEMENT   |        |        |  1447 (100)|
|   1 |  SORT AGGREGATE    |        |      1 |            |
|*  2 |   TABLE ACCESS FULL| PEDIDO |     91 |  1447   (1)|
-----------------------------------------------------------

Peeked Binds (identified by position):
--------------------------------------

   1 - (VARCHAR2(30), CSID=873): '30038'

Predicate Information (identified by operation id):
---------------------------------------------------

   2 - filter("CODIGO_POSTAL"=:B1)

== 3 · Historia del plan en AWR (si la sentencia llegó a una instantánea) ==

   SNAP_ID  PLAN_HASH       EJEC    MS_EJEC  GETS_EJEC
---------- ---------- ---------- ---------- ----------
        49 2982358210      34151        0.3         93
-- ¿Dos plan_hash distintos para el mismo SQL_ID? El plan ha cambiado: playbook PB-3.
total 108
-rw-r--r-- 1 juan_carlos juan_carlos 2013 Dec 13 17:28 20261213T162832Z_t6-plan.txt
-rw-r--r-- 1 juan_carlos juan_carlos  740 Dec 13 17:26 20261213T162625Z_t6-top.txt
-rw-r--r-- 1 juan_carlos juan_carlos 1356 Dec 13 17:26 20261213T162624Z_t6-salud.txt
-rw-r--r-- 1 juan_carlos juan_carlos  739 Dec 13 17:16 20261213T161602Z_t6-spm.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2353 Dec 13 17:16 20261213T161602Z_t6-plan.txt
-rw-r--r-- 1 juan_carlos juan_carlos  609 Dec 13 17:10 20261213T161008Z_t6-spm.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2092 Dec 13 17:10 20261213T161008Z_t6-plan.txt

==================== PROMPT 2 ====================

me he olvidado de la entrada 60, ¿podrías volvermela a redactar? Por favor

==================== PROMPT 3 ====================

17:05:27 E021 SYS@FREE> SET LINESIZE 220
SET PAGESIZE 100

SPOOL /tmp/E021_INC-610_diagnostico.txt

PROMPT == INC-610 - E021 - Diagnostico del optimizador ==

SHOW USER
SHOW CON_NAME

SELECT SYSTIMESTAMP AS momento FROM dual;

SELECT dbid, name FROM v$database;

PROMPT == Configuracion actual de la PDB ==

SELECT name,
       value,
       default_value,
       isdefault,
       ispdb_modifiable,
       issys_modifiable
FROM v$system_parameter
WHERE name = 'optimizer_index_cost_adj';

PROMPT == Configuracion persistente ==

SELECT sid, name, value, isspecified, con_id
FROM v$spparameter
WHERE name = 'optimizer_index_cost_adj';

PROMPT == Plan real con OUTLINE ==

SELECT plan_table_output
FROM TABLE(
    DBMS_XPLAN.DISPLAY_CURSOR(
        '53mx77snb43uw',
        0,
        'TYPICAL +PREDICATE +OUTLINE +PEEKED_BINDS'
    )
);

SPOOL OFF17:05:29 E021 SYS@FREE> 17:05:29 E021 SYS@FREE> 17:05:29 E021 SYS@FREE> 17:05:29 E021 SYS@FREE> 17:05:29 E021 SYS@FREE> == INC-610 - E021 - Diagnostico del optimizador ==
17:05:29 E021 SYS@FREE> 17:05:29 E021 SYS@FREE> USER is "SYS"
17:05:29 E021 SYS@FREE>
CON_NAME
------------------------------
FREEPDB1
17:05:29 E021 SYS@FREE> 17:05:29 E021 SYS@FREE>
MOMENTO
---------------------------------------------------------------------------
13-DEC-26 05.05.29.701113 PM +00:00

1 row selected.

17:05:29 E021 SYS@FREE> 17:05:29 E021 SYS@FREE>
      DBID NAME
---------- ----------------------------------------
1509902213 FREE

1 row selected.

17:05:29 E021 SYS@FREE> 17:05:29 E021 SYS@FREE> == Configuracion actual de la PDB ==
17:05:29 E021 SYS@FREE> 17:05:29 E021 SYS@FREE> 17:05:29   2  17:05:29   3  17:05:29   4  17:05:29   5  17:05:29   6  17:05:29   7  17:05:29   8
NAME                                     VALUE                               DEFAULT_VALUE            ISDEFAULT  ISPDB_MODIFIABLE  ISSYS_MODIFIABLE
---------------------------------------- ----------------------------------- ----------------------------------- ---------- ----------------- -----------------
optimizer_index_cost_adj                 4700                                100                      TRUE        TRUE              IMMEDIATE

1 row selected.

17:05:29 E021 SYS@FREE> 17:05:29 E021 SYS@FREE> == Configuracion persistente ==
17:05:29 E021 SYS@FREE> 17:05:29 E021 SYS@FREE> 17:05:29   2  17:05:29   3
SID                                                                              NAME                  VALUE                        ISSPEC     CON_ID
-------------------------------------------------------------------------------- ---------------------------------------- ----------------------------------- ------ ----------
*                                                                                optimizer_index_cost_adj               4700                                TRUE            3

1 row selected.

17:05:29 E021 SYS@FREE> 17:05:29 E021 SYS@FREE> == Plan real con OUTLINE ==
17:05:29 E021 SYS@FREE> 17:05:29 E021 SYS@FREE> 17:05:29   2  17:05:29   3  17:05:29   4  17:05:29   5  17:05:29   6  17:05:29   7  17:05:29   8
PLAN_TABLE_OUTPUT
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID: 53mx77snb43uw, child number: 0 cannot be found


2 rows selected.

17:05:29 E021 SYS@FREE> 17:05:29 E021 SYS@FREE>
17:05:30 E021 SYS@FREE>

==================== PROMPT 4 ====================

17:09:09 E021 SYS@FREE> SPOOL /tmp/E021_INC-610_diagnostico.txt APPEND

PROMPT == Recuperacion complementaria del OUTLINE ==

SELECT SYSTIMESTAMP AS momento FROM dual;

SELECT sql_id, child_number, plan_hash_value
FROM v$sql
WHERE sql_id = '53mx77snb43uw';

SELECT plan_table_output
FROM TABLE(
    DBMS_XPLAN.DISPLAY_CURSOR(
        '53mx77snb43uw',
        NULL,
        'TYPICAL +PREDICATE +OUTLINE +PEEKED_BINDS'
    )
);

SPOOL OFF17:09:11 E021 SYS@FREE> 17:09:11 E021 SYS@FREE> == Recuperacion complementaria del OUTLINE ==
17:09:11 E021 SYS@FREE> 17:09:11 E021 SYS@FREE>
MOMENTO
---------------------------------------------------------------------------
13-DEC-26 05.09.11.821288 PM +00:00

1 row selected.

17:09:11 E021 SYS@FREE> 17:09:11 E021 SYS@FREE> 17:09:11   2  17:09:11   3
SQL_ID        CHILD_NUMBER PLAN_HASH_VALUE
------------- ------------ ---------------
53mx77snb43uw            0      2571571058

1 row selected.

17:09:11 E021 SYS@FREE> 17:09:11 E021 SYS@FREE> 17:09:11   2  17:09:11   3  17:09:11   4  17:09:11   5  17:09:11   6  17:09:11   7  17:09:11   8
PLAN_TABLE_OUTPUT
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  53mx77snb43uw, child number 0
-------------------------------------
SELECT /*+ t6_cp_v2 */ COUNT(*), SUM(IMPORTE) FROM T6.PEDIDO WHERE
CODIGO_POSTAL = :B1

Plan hash value: 2571571058

-----------------------------------------------------------------------------
| Id  | Operation          | Name   | Rows  | Bytes | Cost (%CPU)| Time     |
-----------------------------------------------------------------------------
|   0 | SELECT STATEMENT   |        |       |       |  1447 (100)|          |
|   1 |  SORT AGGREGATE    |        |     1 |    11 |            |          |
|*  2 |   TABLE ACCESS FULL| PEDIDO |    91 |  1001 |  1447   (1)| 00:00:01 |
-----------------------------------------------------------------------------

Outline Data
-------------

  /*+
      BEGIN_OUTLINE_DATA
      IGNORE_OPTIM_EMBEDDED_HINTS
      OPTIMIZER_FEATURES_ENABLE('23.1.0')
      DB_VERSION('23.1.0')
      OPT_PARAM('optimizer_index_cost_adj' 4700)
      ALL_ROWS
      OUTLINE_LEAF(@"SEL$1")
      FULL(@"SEL$1" "PEDIDO"@"SEL$1")
      END_OUTLINE_DATA
  */

Peeked Binds (identified by position):
--------------------------------------

   1 - :B1 (VARCHAR2(30), CSID=873): '30038'

Predicate Information (identified by operation id):
---------------------------------------------------

   2 - filter("CODIGO_POSTAL"=:B1)

Hint Report (identified by operation id / Query Block Name / Object Alias):
Total hints for statement: 1 (E - Syntax error (1))
---------------------------------------------------------------------------

   1 -  SEL$1
         E -  t6_cp_v2


47 rows selected.

==================== PROMPT 5 ====================

$ incidente INC-610 verificar
== INC-610 · verificar · alumno E021 · semilla 21
OK    Incidente INC-610 roto para E021 (semilla 21) el 2026-12-13 16:24 · optimizer_index_cost_adj = 4700 en FREEPDB1
FALLO optimizer_index_cost_adj de FREEPDB1 = 4700 (por defecto, 100)
FALLO No queda el valor guardado en el SPFILE de la PDB (se quitó con RESET)
FALLO La V2 de la búsqueda vuelve a usar IX_T6_PED_CP
   evidencia: docs/bitacora/lab7/evidencia/incidentes/20261213T170902Z_INC-610_verificar.txt
!! Aún hay comprobaciones en FALLO: sigue el playbook

==================== PROMPT 6 (archivo adjunto) ====================

juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ archivo="docs/bitacora/lab7/evidencia/incidentes/$(date -u +%Y%m%dT%H%M%SZ)_INC-610_diagnostico.txt"

docker exec oralab-26ai ls -l /tmp/E021_INC-610_diagnostico.txt &&
docker cp oralab-26ai:/tmp/E021_INC-610_diagnostico.txt "$archivo" &&
chmod 644 "$archivo" &&
echo "$archivo" &&
cat "$archivo" &&
sha256sum "$archivo"
-rw-r--r-- 1 oracle oinstall 18975 Dec 13 17:09 /tmp/E021_INC-610_diagnostico.txt
Successfully copied 19kB (transferred 21kB) to /home/juan_carlos/oracle-database-lab/docs/bitacora/lab7/evidencia/incidentes/20261213T171058Z_INC-610_diagnostico.txt
docs/bitacora/lab7/evidencia/incidentes/20261213T171058Z_INC-610_diagnostico.txt
17:05:29 E021 SYS@FREE>
17:05:29 E021 SYS@FREE> PROMPT == INC-610 - E021 - Diagnostico del optimizador ==
== INC-610 - E021 - Diagnostico del optimizador ==
17:05:29 E021 SYS@FREE>
17:05:29 E021 SYS@FREE> SHOW USER
USER is "SYS"
17:05:29 E021 SYS@FREE> SHOW CON_NAME

CON_NAME                                                                                                                                                                                                    
------------------------------                                                                                                                                                                              
FREEPDB1                                                                                                                                                                                                    
17:05:29 E021 SYS@FREE>
17:05:29 E021 SYS@FREE> SELECT SYSTIMESTAMP AS momento FROM dual;

MOMENTO                                                                                                                                                                                                     
---------------------------------------------------------------------------                                                                                                                                 
13-DEC-26 05.05.29.701113 PM +00:00                                                                                                                                                                         

1 row selected.

17:05:29 E021 SYS@FREE>
17:05:29 E021 SYS@FREE> SELECT dbid, name FROM v$database;

      DBID NAME                                                                                                                                                                                             
---------- ----------------------------------------                                                                                                                                                         
1509902213 FREE                                                                                                                                                                                             

1 row selected.

17:05:29 E021 SYS@FREE>
17:05:29 E021 SYS@FREE> PROMPT == Configuracion actual de la PDB ==
== Configuracion actual de la PDB ==
17:05:29 E021 SYS@FREE>
17:05:29 E021 SYS@FREE> SELECT name,
17:05:29   2         value,
17:05:29   3         default_value,
17:05:29   4         isdefault,
17:05:29   5         ispdb_modifiable,
17:05:29   6         issys_modifiable
17:05:29   7  FROM v$system_parameter
17:05:29   8  WHERE name = 'optimizer_index_cost_adj';

NAME                                     VALUE                               DEFAULT_VALUE                       ISDEFAULT  ISPDB_MODIFIABLE  ISSYS_MODIFIABLE                                              
---------------------------------------- ----------------------------------- ----------------------------------- ---------- ----------------- -----------------                                             
optimizer_index_cost_adj                 4700                                100                                 TRUE       TRUE              IMMEDIATE                                                     

1 row selected.

17:05:29 E021 SYS@FREE>
17:05:29 E021 SYS@FREE> PROMPT == Configuracion persistente ==
== Configuracion persistente ==
17:05:29 E021 SYS@FREE>
17:05:29 E021 SYS@FREE> SELECT sid, name, value, isspecified, con_id
17:05:29   2  FROM v$spparameter
17:05:29   3  WHERE name = 'optimizer_index_cost_adj';

SID                                                                              NAME                                     VALUE                               ISSPEC     CON_ID                             
-------------------------------------------------------------------------------- ---------------------------------------- ----------------------------------- ------ ----------                             
*                                                                                optimizer_index_cost_adj                 4700                                TRUE            3                             

1 row selected.

17:05:29 E021 SYS@FREE>
17:05:29 E021 SYS@FREE> PROMPT == Plan real con OUTLINE ==
== Plan real con OUTLINE ==
17:05:29 E021 SYS@FREE>
17:05:29 E021 SYS@FREE> SELECT plan_table_output
17:05:29   2  FROM TABLE(
17:05:29   3      DBMS_XPLAN.DISPLAY_CURSOR(
17:05:29   4          '53mx77snb43uw',
17:05:29   5          0,
17:05:29   6          'TYPICAL +PREDICATE +OUTLINE +PEEKED_BINDS'
17:05:29   7      )
17:05:29   8  );

PLAN_TABLE_OUTPUT                                                                                                                                                                                           
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID: 53mx77snb43uw, child number: 0 cannot be found                                                                                                                                                      
                                                                                                                                                                                                            

2 rows selected.

17:05:29 E021 SYS@FREE>
17:05:29 E021 SYS@FREE> SPOOL OFF
17:09:11 E021 SYS@FREE>
17:09:11 E021 SYS@FREE> PROMPT == Recuperacion complementaria del OUTLINE ==
== Recuperacion complementaria del OUTLINE ==
17:09:11 E021 SYS@FREE>
17:09:11 E021 SYS@FREE> SELECT SYSTIMESTAMP AS momento FROM dual;

MOMENTO                                                                                                                                                                                                     
---------------------------------------------------------------------------                                                                                                                                 
13-DEC-26 05.09.11.821288 PM +00:00                                                                                                                                                                         

1 row selected.

17:09:11 E021 SYS@FREE>
17:09:11 E021 SYS@FREE> SELECT sql_id, child_number, plan_hash_value
17:09:11   2  FROM v$sql
17:09:11   3  WHERE sql_id = '53mx77snb43uw';

SQL_ID        CHILD_NUMBER PLAN_HASH_VALUE                                                                                                                                                                  
------------- ------------ ---------------                                                                                                                                                                  
53mx77snb43uw            0      2571571058                                                                                                                                                                  

1 row selected.

17:09:11 E021 SYS@FREE>
17:09:11 E021 SYS@FREE> SELECT plan_table_output
17:09:11   2  FROM TABLE(
17:09:11   3      DBMS_XPLAN.DISPLAY_CURSOR(
17:09:11   4          '53mx77snb43uw',
17:09:11   5          NULL,
17:09:11   6          'TYPICAL +PREDICATE +OUTLINE +PEEKED_BINDS'
17:09:11   7      )
17:09:11   8  );

PLAN_TABLE_OUTPUT                                                                                                                                                                                           
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  53mx77snb43uw, child number 0                                                                                                                                                                       
-------------------------------------                                                                                                                                                                       
SELECT /*+ t6_cp_v2 */ COUNT(*), SUM(IMPORTE) FROM T6.PEDIDO WHERE                                                                                                                                          
CODIGO_POSTAL = :B1                                                                                                                                                                                         
                                                                                                                                                                                                            
Plan hash value: 2571571058                                                                                                                                                                                 
                                                                                                                                                                                                            
-----------------------------------------------------------------------------                                                                                                                               
| Id  | Operation          | Name   | Rows  | Bytes | Cost (%CPU)| Time     |                                                                                                                               
-----------------------------------------------------------------------------                                                                                                                               
|   0 | SELECT STATEMENT   |        |       |       |  1447 (100)|          |                                                                                                                               
|   1 |  SORT AGGREGATE    |        |     1 |    11 |            |          |                                                                                                                               
|*  2 |   TABLE ACCESS FULL| PEDIDO |    91 |  1001 |  1447   (1)| 00:00:01 |                                                                                                                               
-----------------------------------------------------------------------------                                                                                                                               
                                                                                                                                                                                                            
Outline Data                                                                                                                                                                                                
-------------                                                                                                                                                                                               
                                                                                                                                                                                                            
  /*+                                                                                                                                                                                                       
      BEGIN_OUTLINE_DATA                                                                                                                                                                                    
      IGNORE_OPTIM_EMBEDDED_HINTS                                                                                                                                                                           
      OPTIMIZER_FEATURES_ENABLE('23.1.0')                                                                                                                                                                   
      DB_VERSION('23.1.0')                                                                                                                                                                                  
      OPT_PARAM('optimizer_index_cost_adj' 4700)                                                                                                                                                            
      ALL_ROWS                                                                                                                                                                                              
      OUTLINE_LEAF(@"SEL$1")                                                                                                                                                                                
      FULL(@"SEL$1" "PEDIDO"@"SEL$1")                                                                                                                                                                       
      END_OUTLINE_DATA                                                                                                                                                                                      
  */                                                                                                                                                                                                        
                                                                                                                                                                                                            
Peeked Binds (identified by position):                                                                                                                                                                      
--------------------------------------                                                                                                                                                                      
                                                                                                                                                                                                            
   1 - :B1 (VARCHAR2(30), CSID=873): '30038'                                                                                                                                                                
                                                                                                                                                                                                            
Predicate Information (identified by operation id):                                                                                                                                                         
---------------------------------------------------                                                                                                                                                         
                                                                                                                                                                                                            
   2 - filter("CODIGO_POSTAL"=:B1)                                                                                                                                                                          
                                                                                                                                                                                                            
Hint Report (identified by operation id / Query Block Name / Object Alias):                                                                                                                                 
Total hints for statement: 1 (E - Syntax error (1))                                                                                                                                                         
---------------------------------------------------------------------------                                                                                                                                 
                                                                                                                                                                                                            
   1 -  SEL$1                                                                                                                                                                                               
         E -  t6_cp_v2                                                                                                                                                                                      
                                                                                                                                                                                                            

47 rows selected.

17:09:11 E021 SYS@FREE>
17:09:11 E021 SYS@FREE> SPOOL OFF
88132bc6e0091cc199b25b73f5c1f1cb2565103eb59993c65a80a0d1113a76a6  docs/bitacora/lab7/evidencia/incidentes/20261213T171058Z_INC-610_diagnostico.txt
==================== PROMPT 7 ====================

17:12:05 E021 SYS@FREE> SHOW USER
SHOW CON_NAMEUSER is "SYS"
17:12:07 E021 SYS@FREE>

CON_NAME
------------------------------
FREEPDB1
17:12:07 E021 SYS@FREE> SET LINESIZE 220
SET PAGESIZE 100

SPOOL /tmp/E021_INC-610_arreglo.txt

PROMPT == INC-610 - E021 - Arreglo minimo del optimizador ==

SHOW USER
SHOW CON_NAME

SELECT SYSTIMESTAMP AS momento FROM dual;

SELECT dbid, name FROM v$database;

PROMPT == Configuracion efectiva anterior ==

SELECT name, value, default_value, isdefault
FROM v$system_parameter
WHERE name = 'optimizer_index_cost_adj';

PROMPT == Configuracion persistente anterior ==

SELECT sid, name, value, isspecified, con_id
FROM v$spparameter
WHERE name = 'optimizer_index_cost_adj';

PROMPT == Restauracion de la herencia del parametro ==

ALTER SYSTEM RESET optimizer_index_cost_adj SCOPE=BOTH;

PROMPT == Configuracion efectiva posterior ==

SELECT name, value, default_value, isdefault
FROM v$system_parameter
WHERE name = 'optimizer_index_cost_adj';

PROMPT == Configuracion persistente posterior ==

SELECT sid, name, value, isspecified, con_id
FROM v$spparameter
WHERE name = 'optimizer_index_cost_adj';

SPOOL OFF17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE> == INC-610 - E021 - Arreglo minimo del optimizador ==
17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE> USER is "SYS"
17:12:13 E021 SYS@FREE>
CON_NAME
------------------------------
FREEPDB1
17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE>
MOMENTO
---------------------------------------------------------------------------
13-DEC-26 05.12.13.486650 PM +00:00

1 row selected.

17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE>
      DBID NAME
---------- ----------------------------------------
1509902213 FREE

1 row selected.

17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE> == Configuracion efectiva anterior ==
17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE> 17:12:13   2  17:12:13   3
NAME                                     VALUE                               DEFAULT_VALUE            ISDEFAULT
---------------------------------------- ----------------------------------- ----------------------------------- ----------
optimizer_index_cost_adj                 4700                                100                      TRUE

1 row selected.

17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE> == Configuracion persistente anterior ==
17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE> 17:12:13   2  17:12:13   3
SID                                                                              NAME                  VALUE                        ISSPEC     CON_ID
-------------------------------------------------------------------------------- ---------------------------------------- ----------------------------------- ------ ----------
*                                                                                optimizer_index_cost_adj               4700                                TRUE            3

1 row selected.

17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE> == Restauracion de la herencia del parametro ==
17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE>
System altered.

17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE> == Configuracion efectiva posterior ==
17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE> 17:12:13   2  17:12:13   3
NAME                                     VALUE                               DEFAULT_VALUE            ISDEFAULT
---------------------------------------- ----------------------------------- ----------------------------------- ----------
optimizer_index_cost_adj                 100                                 100                      TRUE

1 row selected.

17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE> == Configuracion persistente posterior ==
17:12:13 E021 SYS@FREE> 17:12:13 E021 SYS@FREE> 17:12:13   2  17:12:13   3
SID                                                                              NAME                  VALUE                        ISSPEC     CON_ID
-------------------------------------------------------------------------------- ---------------------------------------- ----------------------------------- ------ ----------
*                                                                                optimizer_index_cost_adj                                                   FALSE           3

1 row selected.

==================== PROMPT 8 ====================

juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ archivo="docs/bitacora/lab7/evidencia/incidentes/$(date -u +%Y%m%dT%H%M%SZ)_INC-610_arreglo.txt"

docker exec oralab-26ai ls -l /tmp/E021_INC-610_arreglo.txt &&
docker cp oralab-26ai:/tmp/E021_INC-610_arreglo.txt "$archivo" &&
chmod 644 "$archivo" &&
echo "$archivo" &&
cat "$archivo" &&
sha256sum "$archivo"
-rw-r--r-- 1 oracle oinstall 6822 Dec 13 17:12 /tmp/E021_INC-610_arreglo.txt
Successfully copied 6.82kB (transferred 8.7kB) to /home/juan_carlos/oracle-database-lab/docs/bitacora/lab7/evidencia/incidentes/20261213T171305Z_INC-610_arreglo.txt
docs/bitacora/lab7/evidencia/incidentes/20261213T171305Z_INC-610_arreglo.txt
17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> PROMPT == INC-610 - E021 - Arreglo minimo del optimizador ==
== INC-610 - E021 - Arreglo minimo del optimizador ==
17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> SHOW USER
USER is "SYS"
17:12:13 E021 SYS@FREE> SHOW CON_NAME

CON_NAME
------------------------------
FREEPDB1
17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> SELECT SYSTIMESTAMP AS momento FROM dual;

MOMENTO
---------------------------------------------------------------------------
13-DEC-26 05.12.13.486650 PM +00:00

1 row selected.

17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> SELECT dbid, name FROM v$database;

      DBID NAME
---------- ----------------------------------------
1509902213 FREE

1 row selected.

17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> PROMPT == Configuracion efectiva anterior ==
== Configuracion efectiva anterior ==
17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> SELECT name, value, default_value, isdefault
17:12:13   2  FROM v$system_parameter
17:12:13   3  WHERE name = 'optimizer_index_cost_adj';

NAME                                     VALUE                               DEFAULT_VALUE                       ISDEFAULT
---------------------------------------- ----------------------------------- ----------------------------------- ----------
optimizer_index_cost_adj                 4700                                100                                 TRUE

1 row selected.

17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> PROMPT == Configuracion persistente anterior ==
== Configuracion persistente anterior ==
17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> SELECT sid, name, value, isspecified, con_id
17:12:13   2  FROM v$spparameter
17:12:13   3  WHERE name = 'optimizer_index_cost_adj';

SID                                                                              NAME                                     VALUE                               ISSPEC     CON_ID
-------------------------------------------------------------------------------- ---------------------------------------- ----------------------------------- ------ ----------
*                                                                                optimizer_index_cost_adj                 4700                                TRUE            3

1 row selected.

17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> PROMPT == Restauracion de la herencia del parametro ==
== Restauracion de la herencia del parametro ==
17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> ALTER SYSTEM RESET optimizer_index_cost_adj SCOPE=BOTH;

System altered.

17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> PROMPT == Configuracion efectiva posterior ==
== Configuracion efectiva posterior ==
17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> SELECT name, value, default_value, isdefault
17:12:13   2  FROM v$system_parameter
17:12:13   3  WHERE name = 'optimizer_index_cost_adj';

NAME                                     VALUE                               DEFAULT_VALUE                       ISDEFAULT
---------------------------------------- ----------------------------------- ----------------------------------- ----------
optimizer_index_cost_adj                 100                                 100                                 TRUE

1 row selected.

17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> PROMPT == Configuracion persistente posterior ==
== Configuracion persistente posterior ==
17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> SELECT sid, name, value, isspecified, con_id
17:12:13   2  FROM v$spparameter
17:12:13   3  WHERE name = 'optimizer_index_cost_adj';

SID                                                                              NAME                                     VALUE                               ISSPEC     CON_ID
-------------------------------------------------------------------------------- ---------------------------------------- ----------------------------------- ------ ----------
*                                                                                optimizer_index_cost_adj                                                     FALSE           3

1 row selected.

17:12:13 E021 SYS@FREE>
17:12:13 E021 SYS@FREE> SPOOL OFF
a2e98919c81e1e92ebe77f182049914de3b5a6c4381b8c2567c82776ccf25612  docs/bitacora/lab7/evidencia/incidentes/20261213T171305Z_INC-610_arreglo.txt

==================== PROMPT 9 ====================

juan_carlos@DESKTOP-QI73K2U ~/oracle-database-lab (perf/7-optimizacion)
$ incidente INC-610 verificar
t6 plan 53mx77snb43uw
t6 top 5 gets t6_cp
ls -lt docs/bitacora/lab7/evidencia/herramientas/ | head -8
== INC-610 · verificar · alumno E021 · semilla 21
OK    Incidente INC-610 roto para E021 (semilla 21) el 2026-12-13 16:24 · optimizer_index_cost_adj = 4700 en FREEPDB1
OK    optimizer_index_cost_adj de FREEPDB1 = 100 (por defecto, 100)
OK    No queda el valor guardado en el SPFILE de la PDB (se quitó con RESET)
OK    La V2 de la búsqueda vuelve a usar IX_T6_PED_CP
   evidencia: docs/bitacora/lab7/evidencia/incidentes/20261213T171331Z_INC-610_verificar.txt
== 1 · Hijos del cursor 53mx77snb43uw ==

      HIJO  PLAN_HASH       EJEC    MS_EJEC  GETS_EJEC BSEN BAWR
---------- ---------- ---------- ---------- ---------- ---- ----
BASELINE
--------------------------------------------------------------------------------------------------------------------------------
         0 2982358210         20        1.8        199 Y    N

== 2 · Plan real (ALLSTATS LAST) con predicados y variables de enlace observadas ==

PLAN_TABLE_OUTPUT
---------------------------------------------------------------------------------------------------------------------------------------------------------------------
SQL_ID  53mx77snb43uw, child number 0
-------------------------------------
SELECT /*+ t6_cp_v2 */ COUNT(*), SUM(IMPORTE) FROM T6.PEDIDO WHERE
CODIGO_POSTAL = :B1

Plan hash value: 2982358210

-----------------------------------------------------------------------------------
| Id  | Operation                            | Name         | E-Rows | Cost (%CPU)|
-----------------------------------------------------------------------------------
|   0 | SELECT STATEMENT                     |              |        |    94 (100)|
|   1 |  SORT AGGREGATE                      |              |      1 |            |
|   2 |   TABLE ACCESS BY INDEX ROWID BATCHED| PEDIDO       |     91 |    94   (0)|
|*  3 |    INDEX RANGE SCAN                  | IX_T6_PED_CP |     91 |     3   (0)|
-----------------------------------------------------------------------------------

Peeked Binds (identified by position):
--------------------------------------

   1 - (VARCHAR2(30), CSID=873): '30038'

Predicate Information (identified by operation id):
---------------------------------------------------

   3 - access("CODIGO_POSTAL"=:B1)

== 3 · Historia del plan en AWR (si la sentencia llegó a una instantánea) ==

   SNAP_ID  PLAN_HASH       EJEC    MS_EJEC  GETS_EJEC
---------- ---------- ---------- ---------- ----------
        49 2982358210      34151        0.3         93
-- ¿Dos plan_hash distintos para el mismo SQL_ID? El plan ha cambiado: playbook PB-3.
== Top 5 sentencias por gets (filtro: t6_cp) ==

SQL_ID         PLAN_HASH       EJEC SEG_TOTAL    MS_EJEC  GETS_EJEC FILAS_EJEC TEXTO
------------- ---------- ---------- --------- ---------- ---------- ---------- ------------------------------------------
53mx77snb43uw 2982358210         20       0.0        1.8        199          1 SELECT /*+ t6_cp_v2 */ COUNT(*), SUM(IMPOR
a2rmfm3zw61d0  339219083          1       0.0       19.5        516          1 SELECT CASE WHEN COUNT(*) > 0 THEN 'OK ' E
-- Siguiente paso: «t6 plan SQL_ID» para ver el plan real de la que más pesa.
total 116
-rw-r--r-- 1 juan_carlos juan_carlos  740 Dec 13 18:13 20261213T171332Z_t6-top.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2265 Dec 13 18:13 20261213T171331Z_t6-plan.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2013 Dec 13 17:28 20261213T162832Z_t6-plan.txt
-rw-r--r-- 1 juan_carlos juan_carlos  740 Dec 13 17:26 20261213T162625Z_t6-top.txt
-rw-r--r-- 1 juan_carlos juan_carlos 1356 Dec 13 17:26 20261213T162624Z_t6-salud.txt
-rw-r--r-- 1 juan_carlos juan_carlos  739 Dec 13 17:16 20261213T161602Z_t6-spm.txt
-rw-r--r-- 1 juan_carlos juan_carlos 2353 Dec 13 17:16 20261213T161602Z_t6-plan.txt

```

- **Código recibido (el fragmento, o la ruta del archivo donde está):**

Recuperación de la entrada 60 (sin repetir el diagnóstico):

```bash
grep -n '^## Entrada 61' docs/bitacora/lab7-ia.md
nano +99999 docs/bitacora/lab7-ia.md
grep -n '^## Entrada' docs/bitacora/lab7-ia.md | tail -6
```

El bloque inicial de diagnóstico con SPOOL se recoge en la entrada 61. Fue ejecutado sin modificar parámetros. Ante la ausencia del cursor se propuso repetir la verificación y recuperar el OUTLINE:

```bash
incidente INC-610 verificar
```

```sql
SPOOL /tmp/E021_INC-610_diagnostico.txt APPEND

PROMPT == Recuperacion complementaria del OUTLINE ==

SELECT SYSTIMESTAMP AS momento FROM dual;

SELECT sql_id, child_number, plan_hash_value
FROM v$sql
WHERE sql_id = '53mx77snb43uw';

SELECT plan_table_output
FROM TABLE(
    DBMS_XPLAN.DISPLAY_CURSOR(
        '53mx77snb43uw',
        NULL,
        'TYPICAL +PREDICATE +OUTLINE +PEEKED_BINDS'
    )
);

SPOOL OFF
```

Recuperación del diagnóstico:

```bash
archivo="docs/bitacora/lab7/evidencia/incidentes/$(date -u +%Y%m%dT%H%M%SZ)_INC-610_diagnostico.txt"

docker exec oralab-26ai ls -l /tmp/E021_INC-610_diagnostico.txt &&
docker cp oralab-26ai:/tmp/E021_INC-610_diagnostico.txt "$archivo" &&
chmod 644 "$archivo" &&
echo "$archivo" &&
cat "$archivo" &&
sha256sum "$archivo"
```

Comprobación de sesión y reparación:

```sql
SHOW USER
SHOW CON_NAME
```

```sql
SET LINESIZE 220
SET PAGESIZE 100

SPOOL /tmp/E021_INC-610_arreglo.txt

PROMPT == INC-610 - E021 - Arreglo minimo del optimizador ==

SHOW USER
SHOW CON_NAME

SELECT SYSTIMESTAMP AS momento FROM dual;

SELECT dbid, name FROM v$database;

PROMPT == Configuracion efectiva anterior ==

SELECT name, value, default_value, isdefault
FROM v$system_parameter
WHERE name = 'optimizer_index_cost_adj';

PROMPT == Configuracion persistente anterior ==

SELECT sid, name, value, isspecified, con_id
FROM v$spparameter
WHERE name = 'optimizer_index_cost_adj';

PROMPT == Restauracion de la herencia del parametro ==

ALTER SYSTEM RESET optimizer_index_cost_adj SCOPE=BOTH;

PROMPT == Configuracion efectiva posterior ==

SELECT name, value, default_value, isdefault
FROM v$system_parameter
WHERE name = 'optimizer_index_cost_adj';

PROMPT == Configuracion persistente posterior ==

SELECT sid, name, value, isspecified, con_id
FROM v$spparameter
WHERE name = 'optimizer_index_cost_adj';

SPOOL OFF
```

Recuperación de la evidencia de reparación:

```bash
archivo="docs/bitacora/lab7/evidencia/incidentes/$(date -u +%Y%m%dT%H%M%SZ)_INC-610_arreglo.txt"

docker exec oralab-26ai ls -l /tmp/E021_INC-610_arreglo.txt &&
docker cp oralab-26ai:/tmp/E021_INC-610_arreglo.txt "$archivo" &&
chmod 644 "$archivo" &&
echo "$archivo" &&
cat "$archivo" &&
sha256sum "$archivo"
```

Verificación final:

```bash
incidente INC-610 verificar
t6 plan 53mx77snb43uw
t6 top 5 gets t6_cp
ls -lt docs/bitacora/lab7/evidencia/herramientas/ | head -8
```

- **Dónde lo usé (parte, script o pregunta):** Parte G, INC-610, alumno E021, semilla 21. PB-3 y RB-1. 
Terminal 1 para las herramientas del kit y recuperación de evidencias; terminal 2 (SYS en FREEPDB1) para diagnóstico y reparación. También recuperación documental de la entrada 60.

- **Propósito (para qué lo necesitaba):**

Confirmar el parámetro alterado y su persistencia, recuperar el OUTLINE, conservar la trazabilidad del diagnóstico, restaurar la configuración heredada y verificar la recuperación del acceso mediante índice sin modificar el código ni los índices.

- **Qué hace (con mis palabras; línea a línea si es SQL corto):** Poder identificar el parámetro OPTIMIZER_INDEX_COST_ADJ presentaba un valor de 4700 en FREEPDB1 frente al predeterminado de 100. Mediante V$SYSTEM_PARAMETER y V$SPPARAMETER he comprobado tanto su valor efectivo como su configuración persistente.

La primera recuperación del OUTLINE no encontró el cursor. Por ello, fue repetida la verificación del incidente y se recuperó posteriormente el plan mediante DBMS_XPLAN.DISPLAY_CURSOR. El OUTLINE confirmó la presencia de OPT_PARAM con el valor 4700 y el recorrido completo de PEDIDO.

Fue ejecutado ALTER SYSTEM RESET con SCOPE=BOTH dentro de FREEPDB1, eliminando la configuración explícita del parámetro y recuperando el valor 100.

Finalmente, la verificación oficial confirmó que la versión V2 volvía a utilizar IX_T6_PED_CP. Las lecturas disminuyeron de 5.676 a 199 y el tiempo medio SQL de 20,5 a 1,8 milisegundos. La intervención quedó registrada mediante SPOOL y conservé sus evidencias con las correspondientes huellas SHA-256.

- **Evidencia de ejecución (archivo de docs/bitacora/lab7/evidencia con mi cabecera):**

docs/bitacora/lab7/evidencia/incidentes/20261213T162406Z_INC-610_romper.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T162624Z_t6-salud.txt

docs/bitacora/lab7/evidencia/incidentes/20261213T162625Z_INC-610_verificar.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T162625Z_t6-top.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T162832Z_t6-plan.txt

docs/bitacora/lab7/evidencia/incidentes/20261213T170902Z_INC-610_verificar.txt

docs/bitacora/lab7/evidencia/incidentes/20261213T171058Z_INC-610_diagnostico.txt

docs/bitacora/lab7/evidencia/incidentes/20261213T171305Z_INC-610_arreglo.txt

docs/bitacora/lab7/evidencia/incidentes/20261213T171331Z_INC-610_verificar.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T171331Z_t6-plan.txt

docs/bitacora/lab7/evidencia/herramientas/20261213T171332Z_t6-top.txt

SHA-256 del diagnóstico: `88132bc6e0091cc199b25b73f5c1f1cb2565103eb59993c65a80a0d1113a76a6`.

SHA-256 del arreglo: `a2e98919c81e1e92ebe77f182049914de3b5a6c4381b8c2567c82776ccf25612`.

Resultados registrados:

- El filtro inicial por ISDEFAULT = FALSE no encontró el parámetro; la consulta específica mostró ISDEFAULT = TRUE pese al valor 4700.
- V$SPPARAMETER: CON_ID 3, SID *, ISSPECIFIED TRUE antes; FALSE y VALUE vacío después.
- La primera consulta DISPLAY_CURSOR no encontró el hijo 0. Se conservó ese resultado y se recuperó el cursor tras repetir la verificación. No se conoce la causa exacta de su ausencia inicial.
- OUTLINE anterior: OPT_PARAM('optimizer_index_cost_adj' 4700), FULL(@"SEL$1" "PEDIDO"@"SEL$1").
- RESET SCOPE=BOTH aplicado a las 17:12:13 UTC del 13/12/2026, SYS, FREEPDB1, DBID 1509902213. System altered. Valor efectivo 4700 → 100.
- SQL_ID 53mx77snb43uw; plan 2571571058 → 2982358210; TABLE ACCESS FULL → INDEX RANGE SCAN IX_T6_PED_CP y TABLE ACCESS BY INDEX ROWID BATCHED.
- Predicado FILTER → ACCESS; bind VARCHAR2(30) '30038'; E-Rows 91 antes y después.
- 20 ejecuciones por medición; lecturas 5676 → 199; tiempo medio SQL 20,5 → 1,8 ms; coste estimado 1447 → 94. Reducción de lecturas 96,49 %, tiempo 91,22 %, coste 93,50 % (calculados sobre valores mostrados).
- Verificación final 4 OK, 0 FALLO. No se ha medido independientemente la recuperación de todas las pantallas mencionadas por el ticket; se acredita la consulta V2 y la configuración de la PDB.
- Las evidencias manuales contienen cabecera personalizada; no sustituyen las oficiales del kit.
- La petición de recuperar la entrada 60 es documental, sin ejecución SQL adicional.
