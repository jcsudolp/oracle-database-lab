# Laboratorio 6 · Oracle DBA Operations

## Índice

- [I. Preguntas de comprobación (1–20)](#i-preguntas-de-comprobación)
- [II. Preguntas intercaladas (B1–H1)](#ii-preguntas-tipo-examen-intercaladas)
- [III. Simulacro 1Z0-182 (S1–S22)](#iii-simulacro-de-examen-1z0-182)

## I. Preguntas de comprobación

### Partes A–C. Rol operativo, parámetros y estados

#### 1. ¿Cuántos errores ORA- tenía tu alert log en 24 h en la Parte B y a qué se debían? ¿Por qué ese número no es una alarma por sí solo?

Se encontraron 4 registros 'ORA-00800 [Set Priority Failed]', dos por cada arranque (11:26 y 12:46 UTC), correspondientes a LGWR y VKTM. Oracle no pudo establecer la prioridad de dichos procesos; es compatible con restricciones del entorno Docker, pero no se verificó la causa exacta en el sistema operativo. El recuento debe interpretarse según tipo, contexto, impacto y evolución respecto de la línea base. En la lista de turno había 0 sesiones bloqueadas y 0 alertas pendientes, con CDB y PDB operativas. No debe concluirse que todos los ORA sean inofensivos.

**Evidencias:** [Lista de turno](lab6/evidencia/script/20261203T131920Z_01-turno.script.log) · [Detalle del alert log](lab6/evidencia/script/20261203T132628Z_01-detalle-alert-log.script.log).

#### 2. ¿A qué hora empieza y cuánto dura la ventana de mantenimiento de un miércoles en tu base? ¿Qué tareas automáticas corren en ella?

'WEDNESDAY_WINDOW' comienza a las 22:00 y dura 4 horas (final nominal a las 02:00 del jueves). La salida de AutoTask muestra tres clientes habilitados: recopilación de estadísticas del optimizador, asesor de espacio y asesor de ajuste SQL. El estado global ENABLED no demuestra que todos se ejecutasen en un miércoles concreto ni confirma su configuración individual para esa ventana; tampoco se mostró la zona horaria. Para verificar específicamente los clientes por ventana se puede consultar 'DBA_AUTOTASK_WINDOW_CLIENTS' (consulta complementaria no ejecutada).

**Evidencia:** [Automatización](lab6/evidencia/spool/20261203T132636Z_01-automatizacion.spool.log).

#### 3. Explica con tu salida de la Parte C la diferencia entre lo que mostraban V$SPPARAMETER y V$PARAMETER tras el SCOPE = SPFILE. ¿Qué habría pasado en el siguiente reinicio sin el RESET?

| Momento | V$PARAMETER (valor efectivo) | V$SPPARAMETER (valor persistente explícito) |
|---|---:|---|
| Inicial | 200 | Sin fijar; ISSPECIFIED=FALSE |
| SET db_files=250 SCOPE=SPFILE | 200 | 250; ISSPECIFIED=TRUE |
| RESET | 200 | Sin fijar; ISSPECIFIED=FALSE |

'SCOPE=SPFILE' modifica el archivo persistente, no la memoria actual. En el siguiente arranque normal con ese SPFILE, sin RESET, el parámetro habría adoptado 250. El RESET eliminó la configuración introducida por el experimento.

**Evidencia:** [Parámetros y SCOPE](lab6/evidencia/script/20261203T140130Z_02-parametros.script.log).

#### 4. ¿Por qué RESET fue la vuelta atrás correcta para db_files y no lo habría sido para processes? Cita la línea de tu PFILE que lo demuestra.

'''ini
*.processes=200
'''

El PFILE inicial no contiene una asignación explícita de 'db_files', mientras que sí fija 'processes=200'. RESET restaura la ausencia de configuración explícita de db_files. Si se hubiera cambiado processes, la restauración correcta sería volver a fijar 200, no eliminar la configuración. Ejemplo hipotético, no ejecutado: 'ALTER SYSTEM SET processes = 200 SCOPE = SPFILE;'.

**Evidencias:** [PFILE desde SPFILE](https://github.com/jcsudolp/oracle-database-lab/blob/lab6-final/docs/bitacora/lab6/evidencia/config/20261203T140922Z_02-init_desde_spfile.ora) · [Experimento SCOPE](lab6/evidencia/script/20261203T140130Z_02-parametros.script.log).

#### 5. Tras el reinicio sin estado guardado, ¿qué error obtuvo C##OPS_RO y por qué la instancia decía «Database opened»?

'ORA-01109: database not open'. El mensaje 'Database opened' correspondía a la apertura de la CDB, no a todas sus PDB. FREEPDB1 permanecía MOUNTED al haberse descartado el estado guardado. Se abrió la PDB y se ejecutó SAVE STATE; tras el segundo reinicio se comprobó READ WRITE, sin restricción.

'''sql
ALTER PLUGGABLE DATABASE FREEPDB1 OPEN;
ALTER PLUGGABLE DATABASE FREEPDB1 SAVE STATE;
'''

**Evidencia:** [Estados y SAVE STATE](lab6/evidencia/script/20261203T141157Z_02-estados-pdb.script.log).

### Partes D–E · Servicios, sesiones y diccionario

#### 6. ¿Qué SID, SPID y evento tenía la sesión de la aplicación en tu ejecución? ¿Qué te dicen MODULE, ACTION y CLIENT_IDENTIFIER que no te diría USERNAME?

| Campo | Resultado |
|---|---|
| USERNAME | APP_ACADEMIA |
| SID | 53 |
| SERIAL# | 50792 |
| SPID | 8545 |
| MODULE | matriculas |
| ACTION | cierre-periodo |
| CLIENT_IDENTIFIER | ana.garcia@ucam |
| EVENT | PL/SQL lock timer |
| CON_ID | 3 |

SID identifica la sesión; SERIAL# diferencia reutilizaciones de un SID; SPID identifica el proceso del sistema operativo. USERNAME identifica la cuenta de conexión; MODULE, ACTION y CLIENT_IDENTIFIER aportan el contexto funcional, la operación y la identidad de cliente que la aplicación ha establecido. El evento PL/SQL lock timer es una espera temporizada y no demuestra por sí solo contención entre sesiones.

**Evidencia:** [Sesiones](lab6/evidencia/script/20261203T143943Z_03-sesiones.script.log).

#### 7. Tras CANCEL SQL, ¿cuántas transacciones abiertas tenía la aplicación? ¿Y tras KILL SESSION? ¿En qué estado quedó la fila 101 y por qué?

Tras CANCEL SQL permanecía 1 transacción abierta. Tras KILL SESSION quedaron 0 sesiones APP_ACADEMIA y la fila 101 volvió a ACTIVO; esto demuestra que la modificación no confirmada a EGRESADO no persistió. La transacción original quedó deshecha, aunque no se hizo un segundo recuento independiente de V$TRANSACTION. CANCEL SQL no equivale a ROLLBACK de toda la transacción; KILL SESSION termina la sesión y desencadena la recuperación de sus cambios pendientes.

'''sql
ALTER SYSTEM CANCEL SQL '53,50792';
ALTER SYSTEM KILL SESSION '53,50792' IMMEDIATE;
'''

**Evidencia:** [Cancelación y terminación](lab6/evidencia/script/20261203T143943Z_03-sesiones.script.log).

#### 8. ¿Qué valor tiene common_user_prefix en tu imagen? ¿Qué implica para el nombre de una cuenta común?

El valor observado fue 'C##'. Las cuentas comunes creadas por el usuario en la raíz deben respetar ese prefijo, como C##OPS_RO. La cuenta APP_ACADEMIA es local de FREEPDB1 (COMMON=NO, OPEN) y no requiere dicho prefijo. La configuración de otras imágenes puede diferir.

**Evidencia:** [Cuenta de aplicación](lab6/evidencia/script/20261203T143643Z_03-cuenta-app.script.log).

#### 9. Completa con tus cifras la tabla de las tres miradas (ALL_TABLES, DBA_USERS, CDB_USERS, V$DATAFILE) y explica una diferencia.

| Vista | C##OPS_RO en CDB$ROOT | C##OPS_RO en FREEPDB1 | APP_ACADEMIA en FREEPDB1 |
|---|---:|---:|---:|
| USER_TABLES | 0 | 0 | 0 |
| ALL_TABLES de ADMIN_ACADEMIA | 0 | 0 | 1 |
| ALL_USERS | 37 | 47 | 47 |
| DBA_USERS | 37 | 47 | ORA-00942 |
| CDB_USERS | CON_ID 1: 37; CON_ID 3: 47 | CON_ID 3: 47 | ORA-00942 |
| V$DATAFILE | 17 | 10 | ORA-00942 |

La visibilidad depende de la identidad, los privilegios y el contenedor. C##OPS_RO puede consultar el catálogo, pero eso no le otorga acceso a las tablas de negocio. APP_ACADEMIA podía acceder entonces a ACA_ESTUDIANTES mediante privilegios directos. Desde la PDB, CDB_USERS muestra solo los usuarios de esa PDB. Los 84 registros de la consulta en raíz no equivalen a 84 usuarios únicos (las cuentas comunes pueden aparecer en varios contenedores).

**Evidencias:** [Tres miradas](lab6/evidencia/script/20261203T151034Z_04-tres-miradas.script.log) · [Diccionario y CONTAINER_DATA](lab6/evidencia/spool/20261203T151055Z_04-diccionario.spool.log).

#### 10. Con tu salida de 04-deltas: ¿cuántas lecturas lógicas por recorrido y cuánto DB time costó la carga? ¿Qué indica la relación entre DB time y DB CPU?

| Medida | Delta |
|---|---:|
| Recorridos | 10 |
| Lecturas lógicas | 53936 |
| Lecturas por recorrido | 5393,6 ≈ 5394 |
| DB time | 0,29 s |
| DB CPU | 0,28 s |
| Tiempo de reloj | 0,28 s |
| Execute count | 196 |

**Cálculo:** 53936 / 10 = 5393,6; 0,28 / 0,29 × 100 ≈ 96,55 %.

El DB time aproxima CPU más esperas no Idle en llamadas de primer plano. La proximidad al DB CPU apunta a una carga predominantemente de CPU con pocas esperas, a la precisión de las cifras mostradas. No prueba ausencia absoluta de esperas o lecturas físicas. Son deltas de la PDB; otra actividad concurrente podría contribuir. El execute count incluye trabajo adicional, no solamente los diez recorridos.

**Evidencia:** [Deltas](lab6/evidencia/script/20261203T151800Z_04-deltas.script.log).

### Partes F–G · Espacio y acceso

#### 11. Da las tres medidas (asignado, libre, máximo) de TBS_ACADEMIA_HIST antes de la carga y explica cuál usarías para alertar.

| Medida | MiB |
|---|---:|
| Asignado | 10 |
| Libre dentro de lo asignado | 3,9 |
| Máximo | 40 |

El datafile puede autoextenderse en incrementos de 5 MiB hasta 40 MiB. Se registraron 776 bloques usados sobre un máximo de 5120, es decir, 15,16 %. Para anticipar el agotamiento interesa el porcentaje usado respecto al máximo alcanzable ('DBA_TABLESPACE_USAGE_METRICS'), junto con la capacidad real disponible del almacenamiento. El espacio libre interno de 3,9 MiB no refleja por sí solo todo el margen de crecimiento. Se configuraron umbrales de aviso 80 % y crítico 95 %.

**Evidencia:** [Almacenamiento y umbrales](lab6/evidencia/script/20261203T152808Z_05-almacenamiento.script.log).

#### 12. ¿Quién insertó y quién «pagó» en el ORA-01950? ¿Por qué ampliar el tablespace no habría resuelto el ORA-01536?

SYS realizó la inserción en CARGA_HIST.REGISTRO; la cuota corresponde a CARGA_HIST, propietario del segmento. Sin cuota se obtuvo ORA-01950. Con cuota de 2 MiB se llegó a 2097152 bytes consumidos y apareció ORA-01536. Ampliar el datafile no aumenta la cuota del propietario: son límites diferentes. En el ejercicio posterior se amplió la cuota a 30 MiB, permitiendo continuar la carga reanudable.

**Evidencias:** [Cuotas](lab6/evidencia/script/20261203T152808Z_05-almacenamiento.script.log) · [Carga reanudable](lab6/evidencia/script/20261203T153927Z_05-resumable.script.log).

#### 13. ¿Cuánto tiempo estuvo suspendida la carga reanudable y qué evidencia de ello dejó Oracle en el alert log?

| Evento | UTC |
|---|---|
| SUSPENDED, ORA-01536 | 15:39:27.924519 |
| RESUMED | 15:39:41.937904 |
| Diferencia | 14,013385 s |
| Timeout | 180 s |

La sesión APP_ACADEMIA, SID 51, quedó suspendida al superar la cuota de CARGA_HIST. CDB_RESUMABLE mostró SUSPENDED y el evento de espera fue 'statement suspended, wait error to be cleared'. Al aumentar la cuota de 2 a 30 MiB se reanudó la misma sentencia, se insertaron 20000 filas y se confirmó la transacción. El alert log conserva las marcas de suspensión y reanudación. También se observó autoextensión del datafile de 10 a 40 MiB. No confundir los 14,013385 s de suspensión con la duración total de la carga.

**Evidencias:** [Resumable](lab6/evidencia/script/20261203T153927Z_05-resumable.script.log) · [Marcas temporales del alert log](lab6/evidencia/script/20261203T160159Z_05-detalle-resumable.script.log).

#### 14. Antes y después del SHRINK: filas, bloques y cuota consumida. ¿Por qué un DELETE no devolvió el espacio?

| Fase | Filas | Bloques del segmento | Tamaño del segmento (MiB) |
|---|---:|---:|---:|
| Antes del DELETE | 20000 | 2944 | 23 |
| Después del DELETE y COMMIT | 2000 | 2944 | 23 |
| Después de SHRINK SPACE | 2000 | 304 | 2,4 (redondeado) |

Cuota consumida: 23 MiB tras la carga, 2,4 MiB después del SHRINK. No se consultó la cuota por separado inmediatamente después del DELETE.

**Cálculo:** 2944 − 304 = 2640 bloques; 2640 × 8192 / 1048576 = 20,625 MiB recuperados (Aproximadamente 89,67 % del segmento inicial).

DELETE libera espacio para reutilizar dentro del segmento, pero normalmente no reduce su HWM ni devuelve sus extensiones al tablespace. SHRINK compacta las filas, baja la HWM y libera espacio del segmento. Se habilitó ROW MOVEMENT y el tablespace utilizaba ASSM. La cuota máxima permanecía en 30 MiB; lo que bajó fue su consumo.

**Evidencias:** [SHRINK](lab6/evidencia/script/20261203T155556Z_05-hwm-shrink.script.log) · [Cuota después de la carga](lab6/evidencia/script/20261203T153927Z_05-resumable.script.log).

#### 15. ¿Qué valores tenía tu perfil DEFAULT? Justifica dos de los límites de PRF_PERSONAS para una persona de secretaría.

| Recurso | DEFAULT observado |
|---|---|
| FAILED_LOGIN_ATTEMPTS | 10 |
| INACTIVE_ACCOUNT_TIME | 365 |
| PASSWORD_GRACE_TIME | 7 |
| PASSWORD_LIFE_TIME | 180 |
| PASSWORD_LOCK_TIME | 1 |
| PASSWORD_REUSE_MAX | UNLIMITED |
| PASSWORD_REUSE_TIME | UNLIMITED |
| PASSWORD_ROLLOVER_TIME | 0 |
| PASSWORD_VERIFY_FUNCTION | NULL |

| Recurso de PRF_PERSONAS | Valor observado |
|---|---|
| FAILED_LOGIN_ATTEMPTS | 3 |
| PASSWORD_LOCK_TIME | 1/1440 día (1 minuto) |
| PASSWORD_LIFE_TIME | 90 días |
| PASSWORD_GRACE_TIME | 7 días |
| INACTIVE_ACCOUNT_TIME | 90 días |
| PASSWORD_VERIFY_FUNCTION | ora12c_verify_function |

Limitar a 3 intentos reduce las oportunidades de adivinación de contraseñas; la función de verificación evita claves débiles (se reprodujo ORA-28003/ORA-20000). La inactividad de 90 días también reduce la permanencia de cuentas sin uso. El bloqueo de un minuto es un valor didáctico, no una recomendación universal para producción. Los valores temporales se expresan en días salvo la función de verificación y los recuentos.

**Evidencias:** [Perfiles y gobierno del acceso](lab6/evidencia/script/20261203T161047Z_06-gobierno-acceso.script.log) · [Pruebas de bloqueo](lab6/evidencia/script/20261203T161333Z_06-probar-acceso.script.log).

#### 16. ¿Por qué Ana pudo leer ACA_MATRICULAS si nadie se la concedió por nombre? ¿Qué error obtuvo al cambiar el nombre de un alumno?

ANA_GARCIA tiene ROL_SECRETARIA_ACADEMIA, que incluye ROL_LECTURA_ACADEMIA. Este último dispone de SELECT ANY TABLE ON SCHEMA ADMIN_ACADEMIA, por lo que puede leer las tablas de ese esquema sin GRANT individual. Se observaron 60000 matrículas y 20000 estudiantes. El permiso de actualización estaba limitado a ESTADO; intentar modificar NOMBRES produjo ORA-41900 (falta de privilegio UPDATE). Se pudo actualizar ESTADO de la fila 105, pero se hizo ROLLBACK.

**Evidencias:** [Roles y privilegios](lab6/evidencia/script/20261203T161047Z_06-gobierno-acceso.script.log) · [Pruebas de Ana](lab6/evidencia/script/20261203T161333Z_06-probar-acceso.script.log).

### Partes H–I · Objetos, diagnóstico y guardia

#### 17. ¿Qué objetos se invalidaron en cada uno de los tres cambios de columna y por qué no se invalidó nada con la columna nueva?

| Cambio en ACA_EST_LAB6 | Resultado |
|---|---|
| Añadir TELEFONO | Ningún objeto invalidado |
| Ampliar EMAIL_INSTITUCIONAL | V_CONTACTO_LAB6 inválida |
| Ampliar NOMBRES | V_ACTIVOS_LAB6 y F_TOTAL_ACTIVOS_LAB6 inválidas; V_CONTACTO_LAB6 seguía inválida del paso anterior |

Oracle rastrea dependencias de grano fino: una columna nueva no utilizada no afecta a las dependencias existentes. La función depende de V_ACTIVOS_LAB6, por lo que la invalidación se propaga. Al invocarla se recompiló automáticamente la cadena necesaria y devolvió 17600; V_CONTACTO seguía inválida hasta la recompilación explícita con UTL_RECOMP.RECOMP_SERIAL. El ejercicio se hizo sobre una copia, no sobre la tabla de negocio.

**Evidencia:** [Objetos, dependencias y recompilación](lab6/evidencia/script/20261203T162130Z_07-objetos.script.log).

#### 18. Según tus advisors, ¿mejoraría el DB time duplicar la SGA? ¿Y por debajo de qué tamaño la PGA tendría sobreasignaciones?

| SGA estimada (MiB) | Factor DB time | Lecturas físicas estimadas |
|---:|---:|---:|
| 768 | 1 | 46426 |
| 1536 | 1 | 37037 |
| 3072 | 1 | 37037 |

| PGA estimada (MiB) | Sobreasignaciones estimadas |
|---:|---:|
| 128 | 4 |
| 256 | 4 |
| 384 | 0 |
| 512 | 0 |
| 1024 | 0 |

Duplicar la SGA de 1536 a 3072 MiB no muestra mejora estimada del DB time ni de las lecturas físicas. Reducirla a la mitad sí incrementa las lecturas estimadas. Para la PGA aparecen sobreasignaciones a 256 y 128 MiB, pero no a 384 MiB. El límite exacto no se midió; se encuentra entre los tamaños muestreados de 256 y 384 MiB si se interpreta como umbral del modelo. Los advisors son estimaciones, no una garantía de rendimiento futuro.

**Evidencias:** [Memoria](lab6/evidencia/script/20261203T162928Z_07-memoria.script.log) · [Spool de advisors](lab6/evidencia/spool/20261203T162930Z_07-memoria.spool.log).

#### 19. ¿Cuántas lecturas lógicas necesitó la consulta de la aplicación según la traza (o tkprof)? ¿Qué línea de la traza lo dice?

247 lecturas lógicas. La traza de la consulta devuelve 'cr=247' (consistent reads), 'cu=0', 'p=0' y 'r=1' en FETCH:

'''text
FETCH #123617070765040:c=0,e=1369,p=0,cr=247,cu=0,mis=0,r=1,dep=0,og=1,plh=3163684005,tim=19444493715
'''

TKPROF confirma query=247, current=0, disk=0, rows=1 para el SELECT COUNT(*) de estudiantes activos. La única fila devuelta contiene el agregado 17600. No se deben sumar valores de otros cursores ajenos a esa sentencia.

**Evidencia:** [ADR, traza y TKPROF](lab6/evidencia/script/20261203T164000Z_07-adr-trazas.script.log).

#### 20. Para cada incidente de la guardia: evidencia clave, intervención y validación (una línea por cada uno).

| Incidente | Evidencia clave | Intervención principal | Validación |
|---|---|---|---|
| INC-601 | SID 176 espera por SID 57; TX con LMODE 6/REQUEST 6, 1 bloque y 1 registro undo | 'ALTER SYSTEM KILL SESSION '57,52303' IMMEDIATE;' | Sin bloqueo original; fila 101 ACTIVO |
| INC-602 | academia_app NO; ORA-12514; listener sin el servicio | 'DBMS_SERVICE.START_SERVICE('academia_app')' (más REGISTER y SAVE STATE ejecutados) | READY; conexión por academia_app; 17600 activos |
| INC-603 | APP_ACADEMIA LOCKED, ORA-28000 | 'ALTER USER app_academia ACCOUNT UNLOCK;' | OPEN; conexión con credenciales existentes; 17600 activos |

**Evidencias:**

- INC-601: [Diagnóstico](lab6/evidencia/script/20261203T165907Z_08-diagnostico.script.log) · [Intervención](lab6/evidencia/script/20261203T170859Z_08-inc601-intervencion.script.log) · [Validación](lab6/evidencia/script/20261203T170917Z_08-inc601-validacion.script.log).
- INC-602: [Error](lab6/evidencia/script/20261203T171308Z_08-inc602-app-antes.script.log) · [Intervención](lab6/evidencia/script/20261203T171322Z_08-inc602-intervencion.script.log) · [Listener](lab6/evidencia/script/20261203T171337Z_08-inc602-listener-despues.script.log) · [Validación](lab6/evidencia/script/20261203T171341Z_08-inc602-validacion.script.log).
- INC-603: [Diagnóstico](lab6/evidencia/script/20261203T171444Z_08-diagnostico.script.log) · [Intervención](lab6/evidencia/script/20261203T171537Z_08-inc603-intervencion.script.log) · [Validación](lab6/evidencia/script/20261203T171549Z_08-inc603-validacion.script.log).
- [Lista de turno posterior a la guardia](lab6/evidencia/script/20261203T171731Z_08-guardia-final.script.log): 0 sesiones bloqueadas y 0 alertas pendientes, sin reiniciar la instancia.

---

## II. Preguntas tipo examen intercaladas

Las letras corresponden al orden de las alternativas del PDF. Los escenarios hipotéticos no deben confundirse con operaciones realmente ejecutadas.

### B1 · Umbrales de espacio

**En una PDB, DBA_TABLESPACE_THRESHOLDS muestra NONE para el tablespace de la aplicación. ¿Qué significa?**

- A. Que el tablespace está vacío.
- B. Que MMON no generará alertas de espacio para ese tablespace hasta que se fije un umbral.
- C. Que se aplica el umbral del 85 % definido en la raíz.
- D. Que el tablespace es de solo lectura.

**La respuesta es B.** NONE indica que no se ha establecido un umbral de ese tipo. La consulta manual de la lista de turno que usa el 85 % no configura por sí sola una alerta automática. En la Parte F se establecieron los umbrales 80/95 para el histórico.

**Evidencia:** Parte B, [Automatización](lab6/evidencia/spool/20261203T132636Z_01-automatizacion.spool.log); Parte F, [Umbrales](lab6/evidencia/script/20261203T152808Z_05-almacenamiento.script.log).

### C1 · Parámetro estático

**Ejecutas ALTER SYSTEM SET db_files = 300 SCOPE = MEMORY y obtienes ORA-02095. ¿Qué cambio aplica el valor en el próximo arranque sin afectar a la instancia actual?**

- A. 'ALTER SYSTEM SET db_files = 300 SCOPE = BOTH;'
- B. 'ALTER SYSTEM SET db_files = 300 SCOPE = SPFILE;'
- C. 'ALTER SESSION SET db_files = 300;'
- D. 'ALTER SYSTEM RESET db_files SCOPE = MEMORY;'

**La respuesta es B.** DB_FILES es estático. SPFILE permite guardar el valor sin cambiar la instancia actual. En la ejecución el valor ensayado fue 250, no 300; la memoria siguió mostrando 200 hasta deshacer la configuración con RESET.

**Evidencia:** Parte C, [Parámetros](lab6/evidencia/script/20261203T140130Z_02-parametros.script.log).

### C2 · Apertura automática de la PDB

**Tras reiniciar el CDB, FREEPDB1 aparece en MOUNTED. ¿Qué dos acciones hacen que, a partir de ahora, se abra sola tras cada reinicio? (Elige dos.)**

- A. 'ALTER PLUGGABLE DATABASE freepdb1 OPEN;'
- B. 'ALTER SYSTEM SET pdb_open = TRUE SCOPE = SPFILE;'
- C. 'ALTER PLUGGABLE DATABASE freepdb1 SAVE STATE;' (con la PDB ya abierta).
- D. 'ALTER PLUGGABLE DATABASE freepdb1 DISCARD STATE;'
- E. 'ALTER DATABASE OPEN RESETLOGS;'

Las acciones son A y C.** Primero se abre y después se guarda el estado. DISCARD STATE elimina la configuración guardada. El segundo reinicio de la Parte C confirmó READ WRITE.

**Evidencia:** Parte C, [Estados de PDB](lab6/evidencia/script/20261203T141157Z_02-estados-pdb.script.log).

### D1 · Cancelar SQL o terminar la sesión

**Una sesión de la aplicación ejecuta una consulta que lleva 40 minutos y tiene una transacción pendiente que no quieres perder. ¿Qué haces primero?**

- A. ALTER SYSTEM KILL SESSION con IMMEDIATE.
- B. ALTER SYSTEM CANCEL SQL sobre esa sesión.
- C. kill -9 del SPID en Linux.
- D. SHUTDOWN IMMEDIATE.

**Primero hago la B.** Se cancela la llamada en curso sin terminar la sesión ni deshacer necesariamente toda la transacción. En la Parte D quedó 1 transacción abierta tras CANCEL SQL. Los 40 minutos son hipotéticos.

**Evidencia:** Parte D, [Sesiones](lab6/evidencia/script/20261203T143943Z_03-sesiones.script.log).

### E1 · Alcance de las vistas CDB

**C##OPS_RO tiene SELECT_CATALOG_ROLE y CONTAINER_DATA = ALL. Conectado por el servicio freepdb1 consulta CDB_USERS. ¿Qué ve?**

- A. Los usuarios de todos los contenedores.
- B. Solo los usuarios de FREEPDB1.
- C. Un error, porque CDB_USERS solo existe en la raíz.
- D. Los usuarios de la raíz y de FREEPDB1, pero no los de PDB$SEED.

**Va a ver la B.** Desde una PDB, el catálogo se limita a ese contenedor. En FREEPDB1 se observaron 47 registros de usuarios, CON_ID 3.

**Evidencia:** Parte E, [Tres miradas](lab6/evidencia/script/20261203T151034Z_04-tres-miradas.script.log).

### F1 · Cuota del propietario

**El usuario APP inserta en la tabla HIST.REGISTRO y recibe ORA-01536 sobre TBS_HIST, que tiene 500 MB libres. ¿Qué lo resuelve con el menor cambio?**

- A. 'ALTER TABLESPACE tbs_hist ADD DATAFILE ... SIZE 1G;'
- B. 'ALTER USER app QUOTA 100M ON tbs_hist;'
- C. 'ALTER USER hist QUOTA 100M ON tbs_hist;'
- D. 'GRANT UNLIMITED TABLESPACE TO app;'

**La mejor resolución es la C.** La cuota la consume el propietario del segmento, HIST. Aumentar el espacio físico o los privilegios de APP no resuelve su cuota. En el laboratorio se amplió la cuota de CARGA_HIST de 2 a 30 MiB, no la del usuario que insertaba.

**Evidencia:** Parte F, [Cuotas](lab6/evidencia/script/20261203T152808Z_05-almacenamiento.script.log) · [Resumable](lab6/evidencia/script/20261203T153927Z_05-resumable.script.log).

### G1 · Revocación de privilegios

**El usuario A recibió CREATE TABLE WITH ADMIN OPTION y SELECT ON hr.emp WITH GRANT OPTION, y concedió ambos a B. El DBA revoca ambos a A. ¿Qué conserva B?**

- A. Ambos privilegios.
- B. Solo CREATE TABLE.
- C. Solo SELECT ON hr.emp.
- D. Ninguno.

**La solución es la B.** La revocación del privilegio de sistema no se propaga por la cadena ADMIN OPTION; la revocación del privilegio de objeto sí elimina las concesiones dependientes mediante GRANT OPTION. La prueba equivalente utilizó CREATE SESSION y SELECT sobre ACA_ASIGNATURAS, con U6_A y U6_B. B conservó CREATE SESSION y quedaron 0 concesiones de objeto en la prueba.

**Evidencia:** Parte G, [Cascada](lab6/evidencia/script/20261203T161556Z_06-cascada.script.log).

### G2 · Privilegios de esquema

**¿Qué hace GRANT SELECT ANY TABLE ON SCHEMA ventas TO rol_lectura en 23ai/26ai?**

- A. Permite leer cualquier tabla de la base.
- B. Permite leer todas las tablas actuales y futuras del esquema VENTAS, y solo de ese esquema.
- C. Permite leer las tablas actuales de VENTAS, pero no las que se creen después.
- D. Es un error de sintaxis: los privilegios ANY no admiten ON.

**La solución es la B.** El privilegio ANY queda restringido al esquema especificado. ANA_GARCIA pudo leer 60.000 matrículas por el privilegio de esquema heredado, sin GRANT específico sobre ACA_MATRICULAS. El esquema VENTAS es el ejemplo hipotético del test.

**Evidencias:** Parte G, [Gobierno del acceso](lab6/evidencia/script/20261203T161047Z_06-gobierno-acceso.script.log) · [Pruebas](lab6/evidencia/script/20261203T161333Z_06-probar-acceso.script.log).

### H1 · Índices inutilizables

**Tras un ALTER TABLE pedidos MOVE, las consultas por cliente van lentas pero nadie ve errores. ¿Qué es lo más probable?**

- A. La tabla quedó en estado INVALID.
- B. Los índices de la tabla quedaron UNUSABLE y el optimizador los ignora.
- C. Se perdieron las estadísticas del diccionario.
- D. El MOVE dejó la tabla en un tablespace de solo lectura.

**La solución más probable es la B.** Un MOVE convencional sin mantenimiento de índices puede dejar índices UNUSABLE. En la copia ACA_EST_LAB6 el índice IX_EST_LAB6_ESTADO pasó a UNUSABLE y se recuperó con REBUILD ONLINE. En ese escenario el optimizador puede prescindir del índice; no se garantiza que toda operación sobre cualquier índice UNUSABLE esté libre de errores.

**Evidencia:** Parte H, [Objetos e índices](lab6/evidencia/script/20261203T162130Z_07-objetos.script.log).

---

## III. Simulacro de examen 1Z0-182

### S1. ¿Qué proceso genera las alertas de umbral de espacio de los tablespaces?

- A. SMON
- B. MMON
- C. CJQ0
- D. LGWR

**El proceso es B. MMON.** Se encarga de monitorización y alertas de gestión. El laboratorio consultó umbrales y configuró 80/95; no se provocó ni observó específicamente una alerta de MMON en esta prueba.

**Parte B/F.** [Umbrales y automatización](lab6/evidencia/spool/20261203T132636Z_01-automatizacion.spool.log) · [Configuración del histórico](lab6/evidencia/script/20261203T152808Z_05-almacenamiento.script.log).

### S2. Un parámetro tiene ISSYS_MODIFIABLE = DEFERRED. ¿Qué ocurre con ALTER SYSTEM SET ... DEFERRED SCOPE = BOTH?

- A. Cambia para todas las sesiones de inmediato.
- B. Solo se aplica en el próximo arranque.
- C. Se aplica a las sesiones que se conecten a partir de ese momento.
- D. Da ORA-02095.

**La solución es la C.** El cambio diferido se aplica a nuevas sesiones; BOTH lo guarda también en SPFILE. Se observó 'sort_area_size' con ISSYS_MODIFIABLE=DEFERRED. El efecto de modificar ese parámetro con dicha sentencia es teoría, no una prueba adicional ejecutada.

**Parte C.** [Tipos de parámetros](lab6/evidencia/script/20261203T140130Z_02-parametros.script.log).

### S3. ¿Qué sentencia crea una copia de texto de los parámetros en uso, incluidos los calculados por Oracle?

- A. 'CREATE PFILE FROM SPFILE;'
- B. 'CREATE PFILE FROM MEMORY;'
- C. 'CREATE SPFILE FROM PFILE;'
- D. 'ALTER SYSTEM DUMP PARAMETERS;'

**La sentencia es la B.** FROM MEMORY recoge la configuración efectiva en memoria. Se obtuvieron 125 líneas desde memoria y 34 desde SPFILE; son las cifras de los archivos de esta ejecución.

**Parte C.** [PFILE desde memoria](https://github.com/jcsudolp/oracle-database-lab/blob/lab6-final/docs/bitacora/lab6/evidencia/config/20261203T140922Z_02-init_desde_memoria.ora) · [PFILE desde SPFILE](https://github.com/jcsudolp/oracle-database-lab/blob/lab6-final/docs/bitacora/lab6/evidencia/config/20261203T140922Z_02-init_desde_spfile.ora).

### S4. Una PDB está abierta en READ ONLY. ¿Qué dos sentencias la dejan en READ WRITE? (Elige dos.)

- A. 'ALTER PLUGGABLE DATABASE pdb OPEN READ WRITE;'
- B. 'ALTER PLUGGABLE DATABASE pdb OPEN READ WRITE FORCE;'
- C. 'ALTER PLUGGABLE DATABASE pdb CLOSE IMMEDIATE;' seguida de 'ALTER PLUGGABLE DATABASE pdb OPEN;'
- D. 'ALTER PLUGGABLE DATABASE pdb SAVE STATE;'
- E. 'ALTER DATABASE pdb READ WRITE;'

**La dos sentencias son B y C.** FORCE permite cambiar el modo de apertura; la alternativa es cerrar y abrir. En la prueba, OPEN READ WRITE sin FORCE devolvió ORA-65019 y FORCE recuperó READ WRITE. SAVE STATE conserva el estado, no cambia por sí mismo el modo.

**Parte C.** [Estados de PDB](lab6/evidencia/script/20261203T141157Z_02-estados-pdb.script.log).

### S5. ¿Qué vista muestra el estado que se guardó para cada PDB?

- A. V$PDBS
- B. DBA_PDBS
- C. DBA_PDB_SAVED_STATES
- D. V$CONTAINERS

**La vista correcta es la C.** DBA_PDB_SAVED_STATES muestra el estado persistido, mientras V$PDBS permite consultar el modo actual. FREEPDB1 recuperó OPEN guardado y READ WRITE en el segundo arranque.

**Parte C.** [SAVE STATE](lab6/evidencia/script/20261203T141157Z_02-estados-pdb.script.log).

### S6. Un usuario sin el privilegio RESTRICTED SESSION intenta conectarse a una PDB abierta en modo restringido. ¿Qué obtiene?

- A. ORA-01109
- B. ORA-01035
- C. ORA-12514
- D. ORA-28000

**Obtiene el error B.** El modo restringido impide el acceso a usuarios sin el privilegio apropiado. C##OPS_RO obtuvo ORA-01035 durante esta prueba.

**Parte C.** [Modo restringido](lab6/evidencia/script/20261203T141157Z_02-estados-pdb.script.log).

### S7. ¿Qué paquete crea y arranca un servicio en una base sin Grid Infrastructure?

- A. DBMS_SERVICE
- B. DBMS_SCHEDULER
- C. DBMS_MONITOR
- D. DBMS_SESSION

**El paquete correcto es el A.** DBMS_SERVICE permite definir y arrancar servicios. Se creó academia_app en FREEPDB1 y se recuperó durante INC-602 mediante START_SERVICE.

**Parte D/I.** [Servicio](lab6/evidencia/script/20261203T143627Z_03-servicio.script.log) · [Recuperación](lab6/evidencia/script/20261203T171322Z_08-inc602-intervencion.script.log).

### S8. ¿Qué columnas unen V$SESSION con V$PROCESS?

- A. SID = PID
- B. PADDR = ADDR
- C. TADDR = ADDR
- D. SERIAL# = SPID

**Las columnas correctas son las indicadas en B.** V$SESSION.PADDR identifica el proceso asociado por V$PROCESS.ADDR. La sesión 53 se relacionó con el SPID 8545. TADDR=ADDR es la unión con V$TRANSACTION.

**Parte D.** [Sesión y proceso](lab6/evidencia/script/20261203T143943Z_03-sesiones.script.log).

### S9. ¿Qué ocurre con la transacción pendiente de una sesión al ejecutar ALTER SYSTEM CANCEL SQL sobre ella?

- A. Se confirma.
- B. Se deshace.
- C. Sigue abierta: solo se cancela la llamada en curso.
- D. Se convierte en una transacción autónoma.

**Ocurre la situación indicada en C.** La cancelación no deshace automáticamente toda la transacción pendiente. La prueba mostró 1 transacción abierta tras CANCEL SQL.

**Parte D.** [Cancelación](lab6/evidencia/script/20261203T143943Z_03-sesiones.script.log).

### S10. Te conectas como SYSOPER. ¿Qué devuelve SHOW USER?

- A. SYS
- B. SYSOPER
- C. PUBLIC
- D. SYSTEM

**Se devuelve C. PUBLIC. ** En el contexto de la conexión administrativa SYSOPER, SHOW USER devolvió PUBLIC; consultar DBA_USERS produjo ORA-00942. SYSOPER no equivale a SYSDBA.

**Parte D.** [Escalera de privilegios](lab6/evidencia/script/20261203T143943Z_03-sesiones.script.log).

### S11. Conectado a una PDB, ¿qué vista te da las métricas del último minuto de esa PDB?

- A. V$SYSMETRIC
- B. V$CON_SYSMETRIC
- C. V$METRICNAME
- D. DBA_HIST_SYSMETRIC_SUMMARY

**La vista correcta es la B.** V$CON_SYSMETRIC ofrece métricas específicas por contenedor. En la prueba se mostraron cinco métricas de FREEPDB1, con valores redondeados a cero en esa captura inicial.

**Parte E.** [Métricas y deltas](lab6/evidencia/script/20261203T151800Z_04-deltas.script.log).

### S12. ¿Qué dos componentes suma DB time? (Elige dos.)

- A. Tiempo de CPU en llamadas a la base.
- B. Tiempo de los procesos de fondo.
- C. Tiempo de espera no Idle de las sesiones de primer plano.
- D. Tiempo de las sesiones inactivas (Idle).
- E. Tiempo de parse de los procesos de fondo.

**Los dos componentes son A y C.** DB time agrega CPU y esperas no Idle de primer plano. La carga medida dio 0,29 s de DB time y 0,28 s de DB CPU. No equivale necesariamente al tiempo de reloj.

**Parte E.** [Deltas](lab6/evidencia/script/20261203T151800Z_04-deltas.script.log).

### S13. El usuario SYS inserta en la tabla HR.T y recibe ORA-01950 sobre el tablespace USERS. ¿Quién necesita cuota?

- A. SYS
- B. HR
- C. SYSTEM
- D. Nadie: SYS tiene UNLIMITED TABLESPACE.

**El que necesita cuota es B.** HR es el dueño del segmento. El ejemplo equivalente real fue SYS insertando en CARGA_HIST.REGISTRO: la cuota correspondía a CARGA_HIST.

**Parte F.** [ORA-01950 y cuotas](lab6/evidencia/script/20261203T152808Z_05-almacenamiento.script.log).

### S14. ¿Sobre qué dos tipos de tablespace no se puede conceder cuota (ORA-30041)? (Elige dos.)

- A. Undo
- B. SYSAUX
- C. Temporal
- D. Bigfile
- E. De solo lectura

**No puede conceder cuota sobre A y C.** Las cuotas de usuario no se asignan a tablespaces undo ni temporales. En la práctica se reprodujo ORA-30041 al intentar conceder 10 MiB de cuota en TEMP; no se repitió el experimento sobre UNDO.

**Parte F.** [Prueba de cuota](lab6/evidencia/script/20261203T152808Z_05-almacenamiento.script.log).

### S15. Una sesión con RESUMABLE habilitado se queda sin cuota. ¿Qué dos afirmaciones son ciertas? (Elige dos.)

- A. La sentencia se suspende hasta el timeout.
- B. La sentencia se deshace inmediatamente.
- C. La suspensión se ve en DBA_RESUMABLE.
- D. Oracle amplía la cuota automáticamente.
- E. La sesión se desconecta.

**Las dos afirmaciones correctas son A y C.** La suspensión dura hasta corregir el problema o vencer el timeout. En la ejecución se observó SUSPENDED mediante CDB_RESUMABLE y un timeout de 180 s. El DBA amplió manualmente la cuota, y la carga se reanudó aproximadamente 14,013385 s después de suspenderse.

**Parte F.** [Resumable](lab6/evidencia/script/20261203T153927Z_05-resumable.script.log) · [Alert log](lab6/evidencia/script/20261203T160159Z_05-detalle-resumable.script.log).

### S16. ¿Qué requisito previo tiene ALTER TABLE t SHRINK SPACE?

- A. Que la tabla esté en un tablespace bigfile.
- B. ENABLE ROW MOVEMENT y ASSM.
- C. Que la tabla no tenga índices.
- D. Que la base esté en NOARCHIVELOG.

**Tiene como requisito la opción B.** En el caso de la tabla heap del laboratorio, SHRINK necesita ASSM y permitir el movimiento de filas. Se habilitó ROW MOVEMENT y se redujeron los bloques del segmento de 2.944 a 304. Otros tipos de objeto pueden tener restricciones específicas.

**Parte F.** [SHRINK](lab6/evidencia/script/20261203T155556Z_05-hwm-shrink.script.log).

### S17. Un perfil tiene FAILED_LOGIN_ATTEMPTS 3 y PASSWORD_LOCK_TIME 1. Tras tres fallos, ¿qué estado muestra DBA_USERS?

- A. LOCKED
- B. LOCKED(TIMED)
- C. EXPIRED
- D. EXPIRED(GRACE)

**Muestra B.** Un bloqueo por intentos fallidos con tiempo finito aparece como LOCKED(TIMED). El ejercicio de ANA_GARCIA utilizó 3 intentos y un bloqueo de 1 minuto (1/1440 día); el 1 del enunciado representa 1 día, no 1 minuto.

**Parte G.** [Pruebas de acceso](lab6/evidencia/script/20261203T161333Z_06-probar-acceso.script.log).

### S18. A concedió a B un privilegio de sistema que había recibido WITH ADMIN OPTION. El DBA lo revoca a A. ¿Qué pasa con B?

- A. Lo pierde en cascada.
- B. Lo conserva.
- C. Lo pierde solo si A era su creador.
- D. Queda pendiente de confirmación.

**Va a ser conservado, como indica B.** La revocación de privilegios de sistema no se propaga como la de los privilegios de objeto. U6_B conservó CREATE SESSION después de revocarlo a U6_A.

**Parte G.** [Cascada](lab6/evidencia/script/20261203T161556Z_06-cascada.script.log).

### S19. ¿Qué dos acciones dejan un índice en estado UNUSABLE? (Elige dos.)

- A. 'ALTER TABLE ... MOVE' sin UPDATE INDEXES.
- B. 'ALTER INDEX ... UNUSABLE'.
- C. 'ALTER TABLE ... ADD columna'.
- D. GATHER_TABLE_STATS.
- E. 'ALTER INDEX ... REBUILD ONLINE'.

**Las dos acciones son A y B.** Un MOVE convencional como el ejecutado puede invalidar físicamente el índice (UNUSABLE); también se puede marcar explícitamente así. REBUILD ONLINE lo recupera. Solo se ensayó MOVE y REBUILD, no ALTER INDEX UNUSABLE explícito.

**Parte H.** [Objetos e índices](lab6/evidencia/script/20261203T162130Z_07-objetos.script.log).

### S20. ¿Qué procedimiento activa la traza de la sesión de otro usuario indicando su SID y SERIAL#?

- A. DBMS_SESSION.SET_SQL_TRACE
- B. DBMS_MONITOR.SESSION_TRACE_ENABLE
- C. DBMS_SYSTEM.KSDWRT
- D. ALTER SESSION SET SQL_TRACE

**El procedimiento es B.** DBMS_MONITOR permite activar la traza de una sesión identificada por SID y SERIAL#. Se trazó APP_ACADEMIA (SID 48, SERIAL# 45296) y se observaron 247 lecturas lógicas en su consulta.

**Parte H.** [Traza y ADR](lab6/evidencia/script/20261203T164000Z_07-adr-trazas.script.log).

### S21. ¿Qué parámetro fija la raíz del ADR?

- A. BACKGROUND_DUMP_DEST
- B. USER_DUMP_DEST
- C. DIAGNOSTIC_DEST
- D. AUDIT_FILE_DEST

**El parámetro es C.** DIAGNOSTIC_DEST configura la raíz de diagnósticos. La base ADR observada fue '/opt/oracle' y el ADR home '/opt/oracle/diag/rdbms/free/FREE'. La identificación de estas rutas respalda el concepto; no se cambió el parámetro.

**Parte H.** [ADR](lab6/evidencia/script/20261203T164000Z_07-adr-trazas.script.log).

### S22. En la guardia, una sesión espera en «enq: TX - row lock contention». ¿Cuál es el primer paso correcto?

- A. Reiniciar la instancia.
- B. Terminar la sesión que espera.
- C. Identificar al bloqueador (BLOCKING_SESSION) y qué está haciendo.
- D. Aumentar UNDO_RETENTION.

**El primer paso correcto es C.** Primero se preserva el diagnóstico y se identifica el bloqueador. En INC-601 la sesión 176 esperaba por la 57; se verificaron los identificadores y la transacción pendiente antes de terminar al bloqueador.

**Parte I.** [Diagnóstico](lab6/evidencia/script/20261203T165907Z_08-diagnostico.script.log) · [Intervención](lab6/evidencia/script/20261203T170859Z_08-inc601-intervencion.script.log).