# Laboratorio 7 · Respuestas · E021

## Parte B · C01 · Más sesiones no es más rendimiento

1. ¿Cuántas llamadas por segundo y qué p95 tuviste con 1, 2 y 8 sesiones? ¿Qué número de sesiones recomiendas y por qué?

Con una sesión se alcanzaron 10,1 llamadas/s y un p95 de 101,9 ms; con dos, 20 llamadas/s y 103 ms; con ocho, 20,2 llamadas/s y 835 ms. Dos sesiones son la opción más equilibrada: mantienen el 99,01 % del rendimiento de ocho y reducen el p95 un 87,66 %. En este entorno, CPU_COUNT vale 2.
- Evidencias: [entender](lab7/evidencia/casos/20261212T161832Z_C01_entender.txt), [validar](lab7/evidencia/casos/20261212T162846Z_C01_validar.txt), [observar](lab7/evidencia/casos/20261212T162955Z_C01_observar.txt).

2. ¿Qué evento domina con 8 sesiones y qué significa en Oracle Free?

El evento dominante fue `resmgr:cpu quantum`, con 243 de 328 muestras (74,1 %). Las 85 restantes estaban ON CPU (25,9 %). Oracle Free dispone aquí de dos CPU y el Resource Manager limita el acceso a ellas. El AAS de 8,1 frente a CPU_COUNT de 2 indica presión sobre la CPU, no un porcentaje de utilización ni una espera de disco.
- Evidencia: [diagnosticar](lab7/evidencia/casos/20261212T162122Z_C01_diagnosticar.txt).

3. Comprueba la ley de Little (N = X · R) con tus tres medidas.

La ley de Little utiliza la latencia media en segundos, no el p95. Con una sesión: 10,1 × 0,0973 = 0,98273; con dos: 20 × 0,0994 = 1,988; con ocho: 20,2 × 0,390 = 7,878. Los resultados se aproximan a 1, 2 y 7,9 sesiones, respectivamente.
- Evidencia: [observar](lab7/evidencia/casos/20261212T162955Z_C01_observar.txt).

## Parte C · C03 · Literales y análisis completos

1. Análisis completos y tiempo con literales, con variables de enlace y con CURSOR_SHARING = FORCE (tus cifras).

Para las mismas 5.000 llamadas, los literales produjeron 5.053 análisis completos en 1.920 ms; los binds, 28 en 100 ms; y FORCE, 31 en 140 ms. Los binds redujeron los análisis completos un 99,45 % y el tiempo un 94,79 %. FORCE también mejoró el resultado, aunque fue más lento que BIND en esta prueba.
- Evidencias: [diagnosticar](lab7/evidencia/casos/20261212T164826Z_C03_diagnosticar.txt), [solucionar](lab7/evidencia/casos/20261212T164916Z_C03_solucionar.txt), [observar](lab7/evidencia/casos/20261212T165402Z_C03_observar.txt).

2. ¿Por qué FORCE es un puente y no la solución? ¿Qué ve el DBA en V$SQL que lo delata (FORCE_MATCHING_SIGNATURE)?

FORCE sustituye los literales elegibles por variables internas como `:"SYS_B_0"`, pero no corrige el código de la aplicación y puede afectar a las estimaciones. En `V$SQL`, la firma `14573098645096361820` agrupó 728 SQL_ID con 728 ejecuciones: muchas sentencias de un solo uso con la misma estructura. Las variables de enlace explícitas resuelven el problema en origen; FORCE sirve como medida temporal.
- Evidencias: [diagnosticar](lab7/evidencia/casos/20261212T164826Z_C03_diagnosticar.txt), [validar](lab7/evidencia/casos/20261212T165010Z_C03_validar.txt), [observar](lab7/evidencia/casos/20261212T165402Z_C03_observar.txt).

## Parte C · C04 · El informe que se desborda a TEMP

1. Bloques de TEMP, tipo de pasada y tiempo del informe antes y después. ¿Qué hacía el disparador de logon?

El informe LEGADO de un millón de filas tardó 1.510 ms y escribió y leyó 5.456 bloques de TEMP en cada dirección. El trigger `T6.C04_LEGADO` imponía `workarea_size_policy=MANUAL` y `sort_area_size=1048576` (1 MiB). Al eliminarlo, el informe completo tardó 460 ms y el TOP 100, 60 ms, ambos sin TEMP y con pasada OPTIMAL. No se pudo recuperar el tipo de pasada individual de LEGADO; su desbordamiento sí quedó medido.
- Evidencias: [provocar](lab7/evidencia/casos/20261212T165739Z_C04_provocar.txt), [diagnosticar](lab7/evidencia/casos/20261212T170146Z_C04_diagnosticar.txt), [solucionar](lab7/evidencia/casos/20261212T171100Z_C04_solucionar.txt), [observar](lab7/evidencia/casos/20261212T172018Z_C04_observar.txt).

2. ¿Por qué el TOP 100 cabe en memoria y el informe completo no?

El TOP 100 puede conservar únicamente los cien mejores candidatos durante la ordenación, aunque siga leyendo toda la tabla. El informe completo no cabía bajo el límite manual de 1 MiB, pero con AUTO sí cupo en esta prueba: su workarea óptima estimada fue 63,7 MB. El TOP 100 mostró 0,0 MB redondeados. La comparación equivalente es 1.510 frente a 460 ms (69,54 % menos); los 60 ms corresponden a un resultado más pequeño.
- Evidencias: [solucionar](lab7/evidencia/casos/20261212T171100Z_C04_solucionar.txt), [validar](lab7/evidencia/casos/20261212T171734Z_C04_validar.txt), [observar](lab7/evidencia/casos/20261212T172018Z_C04_observar.txt).

## Parte D · C07 · EXPLAIN PLAN frente al plan real

1. Copia el predicado que delata el problema en el plan real y explica de dónde sale.

El predicado fue `2 - filter(TO_NUMBER("CODIGO_POSTAL")=:B1)`. La versión V1 recibía un NUMBER (30038), aunque la columna es de carácter. Oracle convertía la columna a número y no podía aprovechar el índice convencional mediante range scan. V2 adapta el argumento al tipo de la columna mediante `%TYPE`, recuperando `3 - access("CODIGO_POSTAL"=:B1)` y el índice IX_T6_PED_CP.
- Evidencias: [diagnosticar](lab7/evidencia/casos/20261212T172618Z_C07_diagnosticar.txt), [solucionar](lab7/evidencia/casos/20261212T172830Z_C07_solucionar.txt).

2. Lecturas y p95 de V1 y V2. ¿Por qué EXPLAIN PLAN no lo vio?

V1 consumió 5.227 lecturas lógicas y un p95 de 36,8 ms; V2, 95 lecturas y 0,5 ms. Las reducciones fueron del 98,18 % y 98,64 %, respectivamente. El EXPLAIN PLAN de la prueba con `:CP` no reproducía el tipo NUMBER del bind real: mostraba un plan por índice de coste 94, mientras el cursor ejecutado tenía una conversión y un coste de 1.449.
- Evidencias: [entender](lab7/evidencia/casos/20261212T172535Z_C07_entender.txt), [diagnosticar](lab7/evidencia/casos/20261212T172618Z_C07_diagnosticar.txt), [validar](lab7/evidencia/casos/20261212T173150Z_C07_validar.txt).

## Parte D · C08 · E-Rows frente a A-Rows

1. Estimación y filas reales antes y después del grupo de columnas. ¿En qué línea del plan se separan por primera vez?

La primera divergencia importante aparece en la operación 3, TABLE ACCESS BY INDEX ROWID BATCHED sobre CLIENTE: 3 filas estimadas frente a 56 reales. La operación 4 ya mostraba una diferencia menor (50 frente a 56). Con el grupo de columnas, la operación 3 pasó a estimar 50 filas para las mismas 56 reales. El plan conservó su hash 2405883318 y 850 buffers. El plan anterior procede de un registro manual sin cabecera; no se recuperó posteriormente de Oracle.
- Evidencias: [entender](lab7/evidencia/casos/20261213T112804Z_C08_entender.txt), [diagnóstico manual original sin cabecera](lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt), [solucionar](lab7/evidencia/casos/20261213T114349Z_C08_solucionar.txt), [validar](lab7/evidencia/casos/20261213T114443Z_C08_validar.txt), [consulta posterior](lab7/evidencia/casos/20261213T173601Z_C08_recuperacion_historica.txt).

2. ¿Por qué el optimizador multiplicaba mal las dos selectividades?

El optimizador trataba CIUDAD y COMUNIDAD como independientes, pero cada ciudad pertenece a una sola comunidad. Con 100.000 clientes y 2.000 ciudades y 18 comunidades distintas, la estimación independiente es 100.000/(2.000×18) = 2,78, aproximadamente 3 (el kit mostró 2,9). El grupo de columnas tiene 2.000 combinaciones distintas, por lo que estima 50 filas, mucho más cerca de las 56 reales. No se observó una mejora de tiempo o lecturas en esta prueba.
- Evidencias: [entender](lab7/evidencia/casos/20261213T112804Z_C08_entender.txt), [solucionar](lab7/evidencia/casos/20261213T114349Z_C08_solucionar.txt), [observar](lab7/evidencia/casos/20261213T114658Z_C08_observar.txt).

## Parte E · C12 · Estadísticas obsoletas

1. Filas según las estadísticas y reales; método de unión y lecturas antes y después.

Las estadísticas de CARRITO indicaban 100 filas, aunque había 200.100 tras la carga. El optimizador eligió NESTED LOOPS y consumió 212.328 lecturas lógicas. Al recoger estadísticas con `no_invalidate => FALSE`, pasó a HASH JOIN y 5.907 lecturas, un 97,22 % menos. Las lecturas físicas aumentaron de 1.233 a 3.322 y el tiempo del plan de 0,12 a 0,14 s; no quedó demostrada una mejora temporal.
- Evidencias: [entender](lab7/evidencia/casos/20261213T120348Z_C12_entender.txt), [diagnosticar](lab7/evidencia/casos/20261213T120750Z_C12_diagnosticar.txt), [solucionar](lab7/evidencia/casos/20261213T122112Z_C12_solucionar.txt), [validar](lab7/evidencia/casos/20261213T122324Z_C12_validar.txt).

2. ¿Por qué la tarea automática no lo habría arreglado a tiempo? ¿Quién debe recoger y cuándo?

El informe se ejecutó inmediatamente después de la carga, sin garantía de que la tarea automática hubiese recogido las estadísticas. El cambio fue del 200.000 %, por encima de STALE_PERCENT=10. Aunque la tarea estaba habilitada y existían ventanas de mantenimiento, eso no demuestra que hubiese terminado a tiempo. El responsable de la carga, coordinado con el DBA, debe recoger las estadísticas después de cargar y antes de lanzar los informes.
- Evidencias: [t6 estad CARRITO](lab7/evidencia/herramientas/20261213T121144Z_t6-estad.txt), [observar](lab7/evidencia/casos/20261213T123029Z_C12_observar.txt).

## Parte E · C13 · El ciclo de estadísticas con red

1. Describe el ciclo que seguiste (pendientes, probar, publicar, restaurar, bloquear) con la vista que comprueba cada paso.

Tras actualizar 135.277 filas, la estimación era 250.000 frente a 185.277 reales. Se recogió el histograma de ESTADO con PUBLISH FALSE y se contrastaron `DBA_TAB_PENDING_STATS` y `DBA_TAB_STATISTICS`. La prueba con `optimizer_use_pending_statistics=TRUE` y PLAN_TABLE estimó 185.277; después se publicaron las estadísticas y se verificó FREQUENCY en `DBA_TAB_COL_STATISTICS`. `DBA_TAB_STATS_HISTORY` permitió revisar el historial (31 días de retención). RESTORE_TABLE_STATS no eliminó el histograma en esta ejecución; el bloqueo se comprobó mediante STATTYPE_LOCKED=ALL. Tras desbloquear, revertir los datos y recoger con SIZE 1, el histograma quedó NONE y STALE NO.
- Evidencias: [entender](lab7/evidencia/casos/20261213T123512Z_C13_entender.txt), [solucionar](lab7/evidencia/casos/20261213T130350Z_C13_solucionar.txt), [validar](lab7/evidencia/casos/20261213T130614Z_C13_validar.txt), [observar](lab7/evidencia/casos/20261213T130837Z_C13_observar.txt), [comprobación final](lab7/evidencia/herramientas/20261213T131135Z_t6-estad.txt).

2. ¿Qué error obtuviste al recoger sobre estadísticas bloqueadas y cómo se recoge si de verdad hace falta?

La recogida sobre estadísticas bloqueadas devolvió ORA-20005, acompañada por ORA-06512 en la pila PL/SQL. Si existe una necesidad justificada, `DBMS_STATS.GATHER_TABLE_STATS(..., force => TRUE)` permite recoger pese al bloqueo. Esa alternativa no se ejecutó: en el laboratorio se desbloquearon las estadísticas antes de la recogida final.
- Evidencia: [observar](lab7/evidencia/casos/20261213T130837Z_C13_observar.txt).

## Parte E · C14 · El índice invisible

1. Lecturas por apertura del panel antes y después. ¿Cómo probaste el índice sin que lo viera nadie más?

El panel pasó de 5.266 a 118 lecturas por apertura (97,76 % menos), y de 10,8 a 0,19 ms. El índice compuesto `(estado, canal, fecha_pedido)` se creó INVISIBLE ONLINE y se habilitó su consideración únicamente en la sesión de prueba mediante `optimizer_use_invisible_indexes=TRUE`. El plan de prueba consumió 116 buffers. Tras comprobarlo, se restableció FALSE y se hizo visible el índice. No es un índice cubriente de SUM(IMPORTE).
- Evidencias: [provocar](lab7/evidencia/casos/20261213T131518Z_C14_provocar.txt), [entender](lab7/evidencia/casos/20261213T131640Z_C14_entender.txt), [solucionar](lab7/evidencia/casos/20261213T133932Z_C14_solucionar.txt), [validar](lab7/evidencia/casos/20261213T134244Z_C14_validar.txt).

2. Redo con el índice INVISIBLE y VISIBLE: ¿qué demuestra?

Al actualizar 20.000 pedidos, se generaron 9.008 KB de redo sin mantener el índice, frente a 10.403 KB tanto con el índice invisible como visible. El incremento fue de 1.395 KB (15,49 %). La invisibilidad afecta a la selección de planes, pero no evita el mantenimiento del índice durante DML. Los cambios de datos se revirtieron.
- Evidencia: [observar](lab7/evidencia/casos/20261213T134942Z_C14_observar.txt).

## Parte F · C17 · INC-604 con AWR, ASH y ADDM

1. SLI y SLO; p95 antes y después; instantáneas AWR que usaste.

El SLI fue el p95 de las búsquedas y el SLO exigía menos de 20 ms. V1 obtuvo 38,2 ms y V2, 0,58 ms: una reducción del 98,48 %. Con tres sesiones y 120 segundos por carga, las llamadas pasaron de 7.027 a 34.215. Las instantáneas AWR utilizadas fueron la 46 y la 47 para V1, y la 48 y la 49 para V2. Ambos intervalos tuvieron una duración de 121 segundos, tal y como he comprobado consultando la tabla T6.C17_SNAP.
- Evidencias: [provocar](lab7/evidencia/casos/20261213T143008Z_C17_provocar.txt), [entender](lab7/evidencia/casos/20261213T145110Z_C17_entender.txt), [validar](lab7/evidencia/casos/20261213T150916Z_C17_validar.txt), [recuperación histórica](lab7/evidencia/casos/20261213T173641Z_C17_recuperacion_historica.txt), [Confirmación de snapshots AWR](lab7/evidencia/casos/20261213T181330Z_C17_confirmacion_snapshots.txt).

2. ¿Qué dijeron ASH, AWR y ADDM, y qué no podían decirte? ¿Cuál fue el ÚNICO cambio?

ASH, recuperado manualmente para el intervalo original, mostró 294 muestras (257 ON CPU y 37 resmgr); 271 correspondían al SQL V1. AWR registró 6.762 ejecuciones y 4.969,11 gets por ejecución en V1, frente a 34.151 y 93 en V2. ADDM destacó Top SQL (94,44 %) y CPU Throttling (13,58 %), con posibles solapamientos. Estas herramientas orientan el diagnóstico, pero el plan y los tipos de argumentos demostraron la conversión. El único cambio fue utilizar buscar_cp_v2 con un bind compatible con VARCHAR2. La recuperación ASH procede de un registro manual sin cabecera.
- Evidencias: [diagnosticar](lab7/evidencia/casos/20261213T145504Z_C17_diagnosticar.txt), [diagnóstico manual sin cabecera](lab7/evidencia/casos/20261213T150040Z_C17_diagnostico_complementario.txt), [solucionar](lab7/evidencia/casos/20261213T150401Z_C17_solucionar.txt), [observar](lab7/evidencia/casos/20261213T151154Z_C17_observar.txt), [recuperación histórica](lab7/evidencia/casos/20261213T173641Z_C17_recuperacion_historica.txt).

## Parte F · C18 · SQL Plan Management

1. PLAN_HASH_VALUE y lecturas del lunes, del martes y con la línea base.

El lunes simulado utilizaba el plan 1767728868 y 212 gets por ejecución; el martes, 2571571058 y 5.227 gets. La baseline recuperó el plan del lunes con 248 gets, un 95,26 % menos que el martes. El histograma había desaparecido tras SIZE 1; SPM recuperó un acceso eficiente, pero mantuvo la estimación de 250.000 filas. Los 212 gets originales no se recuperaron exactamente.
- Evidencias: [entender](lab7/evidencia/casos/20261213T151650Z_C18_entender.txt), [diagnosticar](lab7/evidencia/casos/20261213T151905Z_C18_diagnosticar.txt), [solucionar](lab7/evidencia/casos/20261213T152210Z_C18_solucionar.txt), [validar](lab7/evidencia/casos/20261213T152620Z_C18_validar.txt).

2. ¿Qué hizo la evolución con el plan nuevo y por qué? ¿Qué queda pendiente para que no vuelva a pasar?

La tarea TASK_203 (EXEC_184) terminó sin errores y no aceptó el candidato `SQL_PLAN_0a27u7nan424b95a18d93` porque no cumplía el criterio de beneficio. El plan bueno `SQL_PLAN_0a27u7nan424ba00b9863` siguió aceptado. Para prevenir la regresión queda corregir las preferencias de estadísticas y conservar el histograma de ESTADO, probando las estadísticas pendientes antes de publicarlas (RB-2). SPM protege el plan, pero no repara las estadísticas.
- Evidencia: [observar](lab7/evidencia/casos/20261213T152808Z_C18_observar.txt).

## Parte G · Incidente 1 · INC-606

Resumen técnico del incidente:

- **Síntoma (con números):** V2 de búsqueda por CP lenta, 5296 gets, 19,3 ms SQL medio; antes de reparar plan 2571571058. [Rotura](lab7/evidencia/incidentes/20261213T153953Z_INC-606_romper.txt), [verificar antes](lab7/evidencia/incidentes/20261213T154033Z_INC-606_verificar.txt).
- **Playbook y pasos seguidos (herramientas y vistas):** PB-2, RB-3; `t6 indices PEDIDO`, `t6 top`, `t6 plan`, revisar DBA_INDEXES y bind VARCHAR2. [Índices](lab7/evidencia/herramientas/20261213T154032Z_t6-indices.txt), [plan antes](lab7/evidencia/herramientas/20261213T154454Z_t6-plan.txt).
- **Causa raíz:** IX_T6_PED_CP VALID pero INVISIBLE; predicado sin conversión; no era C07 repetido.
- **Arreglo aplicado (órdenes exactas) y por qué ese:** `ALTER INDEX T6.IX_T6_PED_CP VISIBLE;` en FREEPDB1; no reconstruir ni cambiar estadísticas. [Registro manual sin cabecera](lab7/evidencia/incidentes/20261213T154743Z_INC-606_arreglo.txt), [comprobación posterior](lab7/evidencia/incidentes/20261213T173358Z_INC-606_comprobacion_posterior.txt).
- **Verificación (archivo de evidencia con todo OK):** 4 OK, 101 gets, 0,4 ms medio SQL; 98,09 % menos gets. [Verificación](lab7/evidencia/incidentes/20261213T154749Z_INC-606_verificar.txt), [plan después](lab7/evidencia/herramientas/20261213T154750Z_t6-plan.txt).
- **Prevención (qué evitaría que se repita):** autorización y auditoría de DDL, control de visibilidad, pruebas aisladas y comparación de planes antes/después.

## Parte G · Incidente 2 · INC-607

Resumen técnico del incidente:

- **Síntoma (con números):** historial cliente 3037, 5982 gets y 28,1 ms SQL medio; plan full scan 2571571058. Segunda comprobación aún rota 6117 gets, no mezclar con primera. [Rotura](lab7/evidencia/incidentes/20261213T155535Z_INC-607_romper.txt), [verificar antes](lab7/evidencia/incidentes/20261213T155620Z_INC-607_verificar.txt).
- **Playbook y pasos seguidos (herramientas y vistas):** PB-3, RB-4; índices, top, plan, SPM; DBA_SQL_PLAN_BASELINES. [SPM](lab7/evidencia/herramientas/20261213T155620Z_t6-spm.txt), [plan antes](lab7/evidencia/herramientas/20261213T160251Z_t6-plan.txt).
- **Causa raíz:** baseline fija, aceptada y habilitada `SQL_PLAN_6jv11k80dz3z995a18d93` imponía plan ineficiente pese a índice de cliente disponible.
- **Arreglo aplicado (órdenes exactas) y por qué ese:** deshabilitar solo la baseline problemática; conservarla para reversibilidad. Bloque ejecutado:

  ```sql
  DECLARE
    n PLS_INTEGER;
  BEGIN
    n := DBMS_SPM.ALTER_SQL_PLAN_BASELINE(
      sql_handle => 'SQL_68ec219200df8fe9',
      plan_name => 'SQL_PLAN_6jv11k80dz3z995a18d93',
      attribute_name => 'ENABLED',
      attribute_value => 'NO');
    DBMS_OUTPUT.PUT_LINE('Planes modificados: ' || n);
  END;
  /
  ```

[Registro manual sin cabecera](lab7/evidencia/incidentes/20261213T161550Z_INC-607_arreglo.txt), [comprobación posterior](lab7/evidencia/incidentes/20261213T173436Z_INC-607_comprobacion_posterior.txt).
- **Verificación (archivo de evidencia con todo OK):** 4 OK, 774 gets, 13 ms SQL medio, plan 3753295838 con IX_T6_PED_CLIENTE, 87,06 % menos gets. Candidato automático habilitado pero no aceptado; no afirmar que se aceptó. [Verificación](lab7/evidencia/incidentes/20261213T161602Z_INC-607_verificar.txt), [plan después](lab7/evidencia/herramientas/20261213T161602Z_t6-plan.txt), [SPM después](lab7/evidencia/herramientas/20261213T161602Z_t6-spm.txt).
- **Prevención (qué evitaría que se repita):** evaluar planes antes de fijarlos, auditar baselines fijas y validar rendimiento ante cambios.

## Parte G · Incidente 3 · INC-610

Resumen técnico del incidente:

- **Síntoma (con números):** pantallas lentas, V2 5676 gets y 20,5 ms SQL medio, plan 2571571058. [Rotura](lab7/evidencia/incidentes/20261213T162406Z_INC-610_romper.txt), [verificar antes](lab7/evidencia/incidentes/20261213T162625Z_INC-610_verificar.txt).
- **Playbook y pasos seguidos (herramientas y vistas):** PB-3, RB-1; salud, top, plan, V$SYSTEM_PARAMETER, V$SPPARAMETER, DISPLAY_CURSOR con OUTLINE. [Salud](lab7/evidencia/herramientas/20261213T162624Z_t6-salud.txt), [plan antes](lab7/evidencia/herramientas/20261213T162832Z_t6-plan.txt), [diagnóstico manual sin cabecera](lab7/evidencia/incidentes/20261213T171058Z_INC-610_diagnostico.txt).
- **Causa raíz:** optimizer_index_cost_adj 4700 frente a 100, persistente en PDB (CON_ID 3), OUTLINE `OPT_PARAM('optimizer_index_cost_adj' 4700)`. ISDEFAULT TRUE no bastaba para detectarlo. El factor 47 afecta la valoración relativa de costes, no significa 47 veces más latencia física. No se recuperó el plan malo en AWR posterior.
- **Arreglo aplicado (órdenes exactas) y por qué ese:** `ALTER SYSTEM RESET optimizer_index_cost_adj SCOPE=BOTH;` en FREEPDB1; valor efectivo 100, entrada persistente no especificada, sin reinicio. [Registro manual sin cabecera](lab7/evidencia/incidentes/20261213T171305Z_INC-610_arreglo.txt), [comprobación posterior](lab7/evidencia/incidentes/20261213T173515Z_INC-610_comprobacion_posterior.txt).
- **Verificación (archivo de evidencia con todo OK):** 4 OK, 199 gets, 1,8 ms SQL medio, plan 2982358210; reducción 96,49 % de gets, 91,22 % de tiempo medio. [Verificación](lab7/evidencia/incidentes/20261213T171331Z_INC-610_verificar.txt), [plan después](lab7/evidencia/herramientas/20261213T171331Z_t6-plan.txt), [consulta histórica posterior](lab7/evidencia/incidentes/20261213T173921Z_INC-610_recuperacion_historica.txt).
- **Prevención (qué evitaría que se repita):** control de cambios de parámetros PDB, comparar valores efectivos/predeterminados/persistentes, verificar planes y SLI; evitar ajustes globales para arreglar una sola consulta.

## Parte H · Reflexión

1. De todo el laboratorio, ¿qué cambio dio más mejora por menos riesgo? Justifícalo con tus números.

Una opción sólida para la reflexión es el cambio de tipo de bind en C07/C17: el p95 pasó de 38,2 a 0,58 ms y los gets de 4.969 a 93 por ejecución, sin añadir índices ni cambiar parámetros globales. También son defendibles C03 (5.053 a 28 hard parses) y C01 (8 a 2 sesiones con rendimiento casi idéntico). La elección depende del riesgo que se considere: en el cambio de bind conviene validar la conservación de ceros iniciales y la equivalencia funcional.
- Evidencias: [C17 validar](lab7/evidencia/casos/20261213T150916Z_C17_validar.txt), [C07 validar](lab7/evidencia/casos/20261212T173150Z_C07_validar.txt), [C03 validar](lab7/evidencia/casos/20261212T165010Z_C03_validar.txt), [C01 validar](lab7/evidencia/casos/20261212T162846Z_C01_validar.txt).

2. Un caso no evaluable (sin ★) que hayas hecho y qué aprendiste de él (opcional, cuenta para la certificación).

No me consta que se haya completado un caso adicional no evaluable.
