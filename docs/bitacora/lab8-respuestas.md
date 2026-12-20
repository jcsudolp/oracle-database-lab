# Laboratorio 8. Respuestas. E021

## Parte B. C01. La sesión bloqueadora

*Págs. 18 y 19*

1. En el árbol de `t8 bloqueos`, ¿quién bloqueaba, en qué estado (STATUS) y cuántos segundos llevaba así? ¿Cuántas sesiones esperaban y qué evento?

En el árbol de `t8 bloqueos` vi que la sesión de Ana (SID 219, SERIAL# 3137) llevaba 26 segundos en estado `INACTIVE`. Aunque Ana ya no estaba trabajando, había dejado un cambio sin confirmar en la cuenta 1 y su transacción seguía bloqueando la fila. Las tres transferencias (SID 46, 65 y 208) esperaban con el evento `enq: TX - row lock contention`. Los 26 segundos corresponden a la consulta manual del árbol. Cuando se guardó el diagnóstico, la misma sesión llevaba ya 172 segundos inactiva.

*Evidencia* `docs/bitacora/lab8/evidencia/casos/20261219T175713Z_C01_diagnosticar.txt`

2. ¿Por qué no se arregla subiendo el aislamiento ni reiniciando la base? ¿Qué hace MAX_IDLE_BLOCKER_TIME y qué valor pusiste?

Porque subir el aislamiento cambia qué datos puede ver cada sesión, pero la transacción de Ana seguiría teniendo la fila bloqueada.\
Por otro lado, reiniciar la base interrumpiría a todos los usuarios y el problema podría repetirse en cuanto alguien dejara otra operación a medias.\
Al terminar la sesión de Ana, se deshizo el cargo de 10 € y pudieron confirmarse los tres abonos de 5 €. El saldo quedó en 1015 €.\
Como prevención, probé `MAX_IDLE_BLOCKER_TIME = 5` para que Oracle termine una sesión que acumule más de cinco minutos inactiva mientras bloquea a otras. Al finalizar la prueba se restableció a 0.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T175713Z_C01_diagnosticar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T180046Z_C01_solucionar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T180050Z_C01_validar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T180528Z_C01_observar.txt`

## Parte B. C02. El interbloqueo (ORA-00060)

*Págs. 19 y 20*

1. Copia las dos filas del grafo (*deadlock graph*) y explica qué tenía y qué pedía cada sesión.

La primera fila del grafo muestra que la sesión 177 tenía el primer recurso TX en modo exclusivo y la 65 lo estaba pidiendo en ese mismo modo. En la segunda fila ocurre lo contrario.\
La sesión 65 tenía el segundo recurso TX en exclusiva y la 177 esperaba conseguirlo. Cada sesión necesitaba que la otra liberase su recurso para poder continuar. Así se formó el interbloqueo.

```text
TX-00070014-000003B5-CE1992F3-00000000         71     177     X        13243      84      65           X   3993
TX-0001000E-000006B3-CE1992F3-00000000         84      65     X         3993      71     177           X  13243
```

*Evidencia* `docs/bitacora/lab8/evidencia/casos/20261219T181002Z_C02_diagnosticar.txt`

2. ¿Qué deshizo Oracle exactamente (la sentencia o la transacción)? ¿Por qué el orden fijo de bloqueo lo evita?

Oracle detectó el ciclo y deshizo la sentencia de L1 que recibió el `ORA-00060`. El trabajo anterior de esa transacción seguía pendiente. Fue el propio manejador de errores del lote el que ejecutó `ROLLBACK` y anuló el resto de la transferencia.

Con `ORDER BY id_cuenta FOR UPDATE`, ambas operaciones reservan primero la cuenta 201 y después la 202, aunque el dinero viaje en sentidos opuestos. Quien espera por la 201 todavía no tiene la 202, por lo que la primera operación puede terminar. Al repetir el lote, ambas transferencias se completaron.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T180709Z_C02_provocar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T180719Z_C02_entender.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T181351Z_C02_solucionar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T181401Z_C02_validar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T181511Z_C02_observar.txt`

## Parte B. C03. La clave ajena sin índice

*Págs. 21 y 22*

1. ¿Qué evento y qué petición (REQUEST) tenía el DELETE en 26ai, y sobre qué tabla apuntaba ROW_WAIT_OBJ#?

La sesión 19 intentaba borrar la cuenta 10003. Esperaba a la sesión 177 con el evento `enq: TX - row lock contention` y pedía el modo compartido `S(4)` en la columna `REQUEST`. Al cruzar `ROW_WAIT_OBJ#` con `DBA_OBJECTS` comprobé que la espera apuntaba a `MOVIMIENTO`, aunque el DELETE se hacía en `CUENTA`. Para comprobar que no quedaran movimientos asociados, Oracle tenía que consultar la tabla hija. La clave ajena `FK_MOV_CUENTA` carecía de un índice por `ID_CUENTA`.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T181707Z_C03_provocar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T181710Z_C03_entender.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T182232Z_C03_diagnosticar.txt`

2. Tiempo del DELETE antes y después del índice. ¿Por qué creaste el índice ONLINE?

Antes del arreglo, la baja llevaba al menos 5 segundos esperando cuando se hizo la consulta. La sesión se interrumpió sin que se pudiera llegar a medir el tiempo total del DELETE. Tras crear `IX_MOV_CUENTA`, el cronómetro marcó `00:00:00.00` para el DELETE, incluso con un INSERT pendiente en la tabla hija. Por tanto, se eligió `ONLINE` para que se pudiera seguir trabajando sobre la tabla durante la creación del índice, aunque esta pueda esperar a que terminen transacciones anteriores.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T181710Z_C03_entender.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T182457Z_C03_solucionar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T182508Z_C03_validar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T182825Z_C03_observar.txt`

## Parte B. C04. La actualización perdida

*Págs. 22 y 23*

1. Saldo esperado y saldo obtenido. Dibuja (en texto) la secuencia de lecturas y escrituras que pierde el ingreso.

La cuenta 400 partía de 1000 €. Con tres ingresos de 100 € esperaba 1300 €, pero el saldo quedó en 1100 €.\
Mientras las lecturas eran I1 leyendo 1000, I2 leyendo 1000 e I3 leyendo 1000; las escrituras eran I1 guardando 1100, I2 guardando 1100 e I3 guardando, también, 1100.\
Los tres procesos calcularon el nuevo saldo a partir del mismo saldo inicial. Cada uno sobrescribió el resultado anterior y se perdió el efecto de dos ingresos.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T183006Z_C04_provocar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T183013Z_C04_entender.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T183132Z_C04_diagnosticar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T183801Z_C04_validar.txt`

2. Compara SELECT ... FOR UPDATE, UPDATE atómico y control optimista con versión: qué ganas y qué pierdes con cada uno.

Con `SELECT … FOR UPDATE`, cada ingreso lee el saldo actualizado y reserva la fila durante las comprobaciones. Se llegó a 1300 €, aunque los tres ingresos tardaron unos 3 segundos.\

Con `UPDATE … SET saldo = saldo + :importe`, la suma se hace directamente sobre la fila. Ahorra la lectura previa, aunque puede haber espera entre escritores y resulta menos flexible si hay que revisar el saldo antes de decidir.\

Con una columna de versión se pueden hacer las comprobaciones sin reservar la fila. Al guardar, se comprueba e incrementa la versión. Si ha cambiado, el UPDATE afecta a cero filas y se tiene que releer y decidir si se reintenta.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T183743Z_C04_solucionar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T183801Z_C04_validar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T183913Z_C04_observar.txt`

## Parte B. C09. ORA-00054 y la cola de pagos

*Págs. 24 y 25*

1. ¿Qué sesión, MODULE/ACTION y modo (LOCKED_MODE) tenía la tabla cuando falló el ALTER TABLE? ¿Cuánto valía DDL_LOCK_TIMEOUT?

La sesión 46, con `MODULE = L8-C09` y `ACTION = cobros`, mantenía bloqueada la tabla `PAGO_PENDIENTE`. En `V$LOCKED_OBJECT` aparecía `LOCKED_MODE = 3`, que corresponde a ROW EXCLUSIVE, y la sesión seguía inactiva con la transacción abierta. El ALTER TABLE necesitaba un bloqueo incompatible. Como `DDL_LOCK_TIMEOUT` valía 0 segundos, falló de inmediato con `ORA-00054`.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T184111Z_C09_entender.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T184235Z_C09_diagnosticar.txt`

2. ¿Qué filas cogió el segundo cobrador con SKIP LOCKED y cuántos segundos esperó el ALTER TABLE con DDL_LOCK_TIMEOUT = 60? ¿Qué diferencia hay entre NOWAIT, WAIT n y SKIP LOCKED?

El segundo cobrador saltó los pagos 1 y 2, que ya estaban reservados, y obtuvo los pagos 3, 4, 5 y 6. Después liberó esas filas con ROLLBACK. En un SELECT FOR UPDATE, `NOWAIT` falla en cuanto encuentra el bloqueo y `WAIT n` permite esperar hasta n segundos. Con `SKIP LOCKED`, el cobrador omite las filas ocupadas y sigue trabajando con las que quedan libres. Al fijar `DDL_LOCK_TIMEOUT = 60`, el ALTER TABLE tardó 5,05 segundos. En cuanto terminó el cobro pudo continuar, sin agotar el minuto disponible.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T184109Z_C09_provocar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T184111Z_C09_entender.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T184343Z_C09_solucionar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T184344Z_C09_validar.txt`

## Parte B. C13. SAVEPOINT y LOCK TABLE

*Págs. 16 y 17*

1. Saldos de 501, 502 y 503 antes y después del arreglo. ¿Qué deshace ROLLBACK TO SAVEPOINT, qué deja y por qué la transacción sigue abierta?

Al fallar el cobro de la comisión de 2 €, se anuló también el pago. Los saldos de las cuentas 501, 502 y 503 quedaron en 1000 €, 1000 € y 0 €, respectivamente. Con el arreglo, el procedimiento estableció `SAVEPOINT antes_comision` después de transferir los 100 €. El `ROLLBACK TO` deshizo solo lo posterior a esa marca. El pago seguía pendiente de confirmación porque volver a una marca permite continuar la misma transacción. Así se pudo registrar la comisión pendiente antes del COMMIT. Tras confirmar, las tres cuentas quedaron en 900 €, 1100 € y 0 €, en el mismo orden.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T174704Z_C13_entender.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T174823Z_C13_diagnosticar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T175059Z_C13_solucionar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T175112Z_C13_validar.txt`

2. ¿Por qué S2, que ya esperaba la fila 502, siguió esperando tras el ROLLBACK TO, y S3 sí la obtuvo? ¿Qué modo TM tenía la tabla y por qué SHARE NOWAIT dio ORA-00054 y ROW SHARE no?

S2 ya estaba esperando a que terminara la transacción de S1 cuando el `ROLLBACK TO` liberó la fila 502. La transacción seguía abierta y S2 continuó esperando. S3 llegó después y pudo reservar la fila en el segundo 6,2. S2 avanzó en el 10,4, cuando S1 hizo el ROLLBACK completo. En la prueba de tabla, el UPDATE mantenía un bloqueo TM en modo `RX(3)`. El modo `SHARE S(4)` era incompatible y por eso SHARE NOWAIT dio `ORA-00054`. En cambio, `ROW SHARE RS(2)` es compatible con RX y Oracle concedió el bloqueo inmediatamente.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T174823Z_C13_diagnosticar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T175227Z_C13_observar.txt`

## Parte B. C14. Lectura consistente del cuadre

*Págs. 25 y 26*

1. DIFERENCIA con READ COMMITTED, con SERIALIZABLE y con READ ONLY. ¿Por qué cambia, si cada consulta es consistente por sí sola?

Con READ COMMITTED se obtuvo una diferencia de 500 €. Entre las dos sumas, otra sesión confirmó un ingreso de ese importe. Cada consulta leyó un saldo coherente con el momento en que empezó; la primera se ejecutó antes del ingreso y la segunda, después.
Con SERIALIZABLE y con READ ONLY obtuve 0 € de diferencia en ambos casos porque las dos sumas mantuvieron la misma visión de los cambios de otras sesiones. El ingreso sí se confirmó. Al validar, la cuenta 1 tenía 1500 € y el informe seguía cuadrando.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T184721Z_C14_entender.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T184836Z_C14_diagnosticar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T185026Z_C14_validar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T185115Z_C14_observar.txt`

2. ¿Qué error dio el UPDATE dentro de READ ONLY? ¿Qué precio tiene alargar una transacción de solo lectura (piensa en el undo y en ORA-01555)?

El UPDATE devolvió `ORA-01456`. Aunque la instrucción asignaba a la columna su mismo saldo, seguía siendo una escritura y READ ONLY la impedía.
Mientras dura el informe, otras sesiones pueden modificar los datos. Oracle recurre al undo para reconstruir las versiones que el informe necesita.
Cuanto más se alarga la lectura, mayor es el riesgo de que se reutilice ese undo y la consulta falle con `ORA-01555`.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T184836Z_C14_diagnosticar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T185026Z_C14_validar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T185115Z_C14_observar.txt`

## Parte C. C05. ORA-01555

*Págs. 28 y 29*

1. Tamaño del undo, AUTOEXTENSIBLE, UNDO_RETENTION y a qué segundo falló el informe. ¿Qué dicen MAXQUERYLEN y SSOLDERRCNT de V$UNDOSTAT?

El informe trabajaba con `UNDO_L8` de 10 MB, `AUTOEXTENSIBLE = NO` y `UNDO_RETENTION = 900` segundos. Solo leyó una fila. El fallo apareció en el segundo 23,1 de la simulación y SQL*Plus midió 20,08 segundos de ejecución del bloque lector. En la franja del diagnóstico que contabilizó el error, `MAXQUERYLEN` figuraba en 0 y `SSOLDERRCNT` en 1. El primer contador muestra la duración máxima registrada de una consulta en esa franja. Para medir este informe usé el cronómetro de SQL*Plus. El segundo contador confirma un ORA-01555.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T190247Z_C05_provocar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T190315Z_C05_entender.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T190455Z_C05_diagnosticar.txt`

2. ¿Quién sufre el error y quién lo provoca? ¿Por qué RETENTION GUARANTEE no es gratis?

El error lo recibió el informe. Al abrir el cursor fijó qué versión de los movimientos debía leer y, entretanto, los lotes modificaron esas filas y confirmaron sus cambios. Con tan poco espacio, Oracle tuvo que reutilizar parte del undo que el lector necesitaba para reconstruir la versión anterior.\
`RETENTION GUARANTEE` protege el undo que aún no ha expirado. Si el fichero ya no puede crecer y se agota el espacio reutilizable, pueden fallar los escritores con `ORA-30036`. En la prueba, con 200 MB, autoextensión y una retención de 1800 segundos, el informe consiguió leer las 200000 filas.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T190315Z_C05_entender.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T190713Z_C05_solucionar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T190809Z_C05_validar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T190924Z_C05_observar.txt`

## Parte C. C06. ORA-30036

*Págs. 30 y 31*

1. Bloques y MB de undo que necesitaba la carga (USED_UBLK) y tamaño del undo cuando falló.

La carga de 200.000 filas falló cuando `UNDO_L8` tenía 10 MB fijos. El error indicaba que Oracle había intentado conseguir otros 8 bloques. Al repetirla con espacio suficiente, la transacción completa utilizó 5.651 bloques de undo según `USED_UBLK`. Con bloques de 8 KiB, el cálculo es 5651 × 8192 / 1048576 = 44,1484 MB. El verificador mostró 44,1 MB, más de cuatro veces la capacidad inicial.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T191440Z_C06_provocar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T191448Z_C06_entender.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T191657Z_C06_diagnosticar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T191735Z_C06_solucionar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T191812Z_C06_validar.txt`

2. ¿Qué pasaría con la atomicidad si partieras la carga en lotes con COMMIT? ¿Cuándo lo aceptarías?

Al fallar el UPDATE único se deshicieron todos los cambios de esa sentencia. Si confirmara cada lote por separado, solo podría deshacer el trabajo posterior al último COMMIT. Por ejemplo, si el tercer lote fallase, los dos primeros ya estarían grabados; cada lote sería atómico, pero la carga completa podría quedar a medias.\
Lo aceptaría al importar registros independientes si pudiera reanudar la carga sin duplicarlos y fuera válido consultar un resultado parcial. En una transferencia dejaría el cargo y el abono dentro de la misma transacción.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T191448Z_C06_entender.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T191812Z_C06_validar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T191849Z_C06_observar.txt`

## Parte C. C12. Recuperación de la instancia

*Págs. 31 y 32*

1. ¿Qué valores tenían las cuentas 1 y 2 tras la caída y por qué una sobrevive y la otra no? Copia las líneas del alert log que lo prueban.

Después del arranque, la cuenta 1 conservó los 1111 € porque el cambio se había confirmado con COMMIT antes de la caída. La cuenta 2 volvió a 1000 €. El cambio a 2222 € seguía pendiente y Oracle lo deshizo al recuperarse. Comprobé los saldos en la validación. En el alert log quedó registrada la aplicación de 35,88 MB de redo y el final de la recuperación.

```text
19:24:00 Started redo application at
19:24:01 Completed redo application of 35.88MB
19:24:01 Completed crash recovery at
```

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T192138Z_C12_provocar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T192402Z_C12_solucionar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T192441Z_C12_validar.txt`

2. ¿Qué parte hace el roll forward (redo) y qué parte el rollback (undo)? ¿Por qué no hubo que restaurar nada?

Durante el roll forward, Oracle aplica el redo necesario para reconstruir los cambios pendientes de escribir en los ficheros de datos, incluso los de operaciones sin confirmar. Después usa el undo para deshacer las transacciones que seguían abiertas al caer la instancia. Ese rollback puede continuar con la base ya abierta. El apagado abrupto dejó disponibles los ficheros de datos, el redo en línea y el undo. Bastó con arrancar la instancia y abrir la PDB, sin restaurar una copia de seguridad.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T192324Z_C12_diagnosticar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T192402Z_C12_solucionar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T192441Z_C12_validar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T192513Z_C12_observar.txt`

## Parte C. C15. Flashback, undo temporal y cambio de undo

*Págs. 33 y 34*

1. SCN anotado, filas de la cuenta 77 antes del borrado, después y recuperadas con AS OF SCN. ¿Hasta cuándo habrías podido recuperarlas?

Anoté el SCN `6015272` cuando la cuenta 77 tenía 20 movimientos. Después del DELETE y del COMMIT quedaban 0 y ya no podía anular el borrado con ROLLBACK. Con `AS OF SCN` pude consultar los 20 movimientos anteriores. El `INSERT … SELECT` los volvió a insertar y, tras confirmar, el recuento volvió a ser 20. La recuperación era posible mientras se conservara el undo necesario para reconstruir ese SCN. Los 900 segundos configurados eran un objetivo de 15 minutos, sin un plazo exacto garantizado.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T192620Z_C15_provocar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T192623Z_C15_entender.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T192630Z_C15_diagnosticar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T192652Z_C15_solucionar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T192657Z_C15_validar.txt`

2. Redo generado por la carga en la tabla temporal con TEMP_UNDO_ENABLED = FALSE y = TRUE. Al cambiar UNDO_TABLESPACE, ¿qué estado tenían los segmentos del undo antiguo y del nuevo?

Al insertar 20000 filas en la tabla temporal medí 124708 bytes de redo con `TEMP_UNDO_ENABLED = FALSE` y 280 bytes con `TRUE`. Con el undo temporal en TEMP, el redo de esa carga se redujo aproximadamente un 99,78 %. Al cambiar el tablespace de undo, vi los 10 segmentos de `UNDOTBS1` en OFFLINE y los 10 de `UNDO_L8B` en ONLINE. Al finalizar, la PDB volvió a usar `UNDOTBS1`.

*Evidencias*
`docs/bitacora/lab8/evidencia/casos/20261219T192630Z_C15_diagnosticar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T192657Z_C15_validar.txt`
`docs/bitacora/lab8/evidencia/casos/20261219T192933Z_C15_observar.txt`

## Parte D. Incidente 1. INC-803

*Págs. 36 y 37*

- **Síntoma (con números):** La baja de la cuenta 10121 seguía sin terminar a pesar de que no tenía movimientos. La primera verificación mostró una sesión en espera, la cuenta todavía presente y ningún índice que empezara por `MOVIMIENTO.ID_CUENTA`.
*Evidencias*
`docs/bitacora/lab8/evidencia/incidentes/20261219T193836Z_INC-803_romper.txt`
`docs/bitacora/lab8/evidencia/incidentes/20261219T193845Z_INC-803_verificar.txt`

- **Pasos del PB-8 seguidos (herramientas y vistas):** Seguí el paso 0 y el apartado A del PB-8. Con `t8 bloqueos` vi que la cafetería (65,49739) bloqueaba a bajas (175,51908). Con `t8 locks MOVIMIENTO` y `t8 locks` revisé los bloqueos de `V$LOCK`. Comprobé la clave con `t8 fk U8` y las operaciones pendientes con `t8 transacciones`. En la consulta manual a `V$SESSION` y `DBA_OBJECTS`, el objeto 75173 correspondía a `MOVIMIENTO`.

- **Causa raíz:** La clave ajena `FK_MOV_CUENTA` carecía de un índice por `ID_CUENTA`. Al comprobar las referencias de la cuenta, el DELETE quedó esperando al TX de la cafetería en modo `S(4)`, aunque la cafetería trabajaba con otra cuenta.
  *Evidencia* · `docs/bitacora/lab8/evidencia/incidentes/20261219T193845Z_INC-803_verificar.txt`

- **Arreglo aplicado (órdenes exactas) y por qué ese:** Tras comprobar el SID y el SERIAL#, ejecuté `t8 matar 65`. Se deshizo el cobro simulado pendiente y la baja pudo completarse sin repetir el DELETE. Después ejecuté `CREATE INDEX u8.ix_movimiento_id_cuenta ON u8.movimiento (id_cuenta) ONLINE;`. Liberé primero el bloqueo porque incluso la creación ONLINE podía esperar a la transacción abierta.

- **Verificación (archivo de evidencia con todo OK):** Con `incidente8 INC-803 verificar` comprobé que ya había un índice válido, que no quedaban sesiones esperando y que la cuenta 10121 se había borrado. Las cuatro comprobaciones dieron OK.

*Evidencia* `docs/bitacora/lab8/evidencia/incidentes/20261219T194835Z_INC-803_verificar.txt`

- **Prevención (qué evitaría que se repita) y qué precio aceptas:** Revisaría las claves ajenas al desplegar cambios en tablas donde se borran registros de la tabla padre. Aceptaría el espacio del índice y el trabajo extra de mantenerlo al insertar o borrar movimientos para evitar que una baja quede pendiente de una operación ajena.

## Parte D. Incidente 2. INC-804

*Págs. 36 y 37*

- **Síntoma (con números):** Contabilidad necesitaba informes de hasta 21 minutos. En la primera prueba el informe falló con `ORA-01555` tras una sola fila mientras los lotes seguían trabajando. La retención estaba en 300 segundos y el fichero no podía crecer.

*Evidencias*
`docs/bitacora/lab8/evidencia/incidentes/20261219T195250Z_INC-804_romper.txt`
`docs/bitacora/lab8/evidencia/incidentes/20261219T195320Z_INC-804_verificar.txt`

- **Pasos del PB-8 seguidos (herramientas y vistas):** Seguí el paso 0 y el apartado E del PB-8. Con `t8 undo` y `t8 parametros` revisé el fichero en `DBA_DATA_FILES`, la retención en `V$PARAMETER` y los contadores de `V$UNDOSTAT`. La consulta manual `t8 alert 30 ORA-01555` confirmó el error a las 19:53:20 en el segmento 20. Al repetir `t8 undo`, `SSOLDERRCNT` marcaba 1.

- **Causa raíz:** Al consultar `t8 undo` vi que la PDB usaba `UNDO_L8` con 10 MB fijos. Los 300 segundos de retención quedaban 960 segundos por debajo de los 1.260 que podían durar los informes. Durante los lotes se reutilizó undo que el lector aún necesitaba para reconstruir los movimientos.
  *Evidencia* · `docs/bitacora/lab8/evidencia/incidentes/20261219T195320Z_INC-804_verificar.txt`

- **Arreglo aplicado (órdenes exactas) y por qué ese:** En `FREEPDB1` ejecuté una adaptación del bloque del C05 para ampliar el fichero a 200 MB y permitir que creciera de 50 en 50 MB hasta 2 GB. Fijé la retención en 1800 segundos para dejar 9 minutos de margen sobre los 21 del cierre. Estas fueron las órdenes efectivas.\
  `ALTER DATABASE DATAFILE '/opt/oracle/product/26ai/dbhomeFree/dbs/undo_l8_01.dbf' RESIZE 200M;`\
  `ALTER DATABASE DATAFILE '/opt/oracle/product/26ai/dbhomeFree/dbs/undo_l8_01.dbf' AUTOEXTEND ON NEXT 50M MAXSIZE 2G;`\
  `ALTER SYSTEM SET undo_retention = 1800;`

- **Verificación (archivo de evidencia con todo OK):** Al repetir `incidente8 INC-804 verificar`, el informe leyó las 200000 filas con los lotes en marcha. El verificador confirmó los 1800 segundos de retención, la autoextensión y las cuatro comprobaciones en OK.

*Evidencia* `docs/bitacora/lab8/evidencia/incidentes/20261219T195727Z_INC-804_verificar.txt`

- **Prevención (qué evitaría que se repita) y qué precio aceptas:** Revisaría el espacio libre y la duración de los cierres antes de reducir el undo. Vigilaría `MAXQUERYLEN` y `SSOLDERRCNT` junto con los tiempos de los informes. Reservar más disco tiene un coste, pero permite absorber los picos de actividad sin imponer una garantía de retención que pueda perjudicar a los escritores.

## Parte E · Reflexión

*Pág. 38*

1. De los once casos ★, ¿cuál se parece más a algo que hayas visto en una aplicación real o en tus prácticas? ¿Qué harías distinto ahora?

Cuando se decidió investigar el INC-803, recordé la sesión de Ana del C01. En los dos casos había una operación que no avanzaba y la sesión que la bloqueaba figuraba como inactiva.\
En C01, las tres transferencias esperaban por la misma cuenta. En el incidente, la cafetería trabajaba con otra cuenta y la espera aparecía en la tabla de movimientos.\
Ahora, antes de cerrar una sesión, miraría quién espera, qué objeto aparece y qué operación se perdería al interrumpirla. Después comprobaría si hay algo que corregir en la aplicación o en los índices.\
En el INC-803, liberar la sesión permitió hacer la baja, pero faltaba crear el índice para evitar que se repitiera.

*Evidencias* `docs/bitacora/lab8/evidencia/casos/20261219T175713Z_C01_diagnosticar.txt`, `docs/bitacora/lab8/evidencia/incidentes/20261219T193845Z_INC-803_verificar.txt`, `docs/bitacora/lab8/evidencia/incidentes/20261219T194835Z_INC-803_verificar.txt`

2. Un caso sin ★ (C07, C08, C10 o C11) que hayas hecho y qué aprendiste de él (opcional, cuenta para la certificación).

En el C07 me llamó la atención que la consulta terminara sin errores y dejara la campaña con 0 destinatarios, aunque había 1.200 clientes ESTANDAR. Al comparar `COUNT(*)` con `COUNT(segmento)` vi que de las dos filas de la lista de vetados solo una tenía valor. El NULL hacía que `NOT IN` diera UNKNOWN para los clientes estándar y el WHERE los descartaba. Con `NOT EXISTS` se excluyó a los clientes PREMIUM y con `c.segmento IS NOT NULL` se dejaron fuera los 200 sin segmento. La campaña quedó con 1.200 destinatarios. Ahora probaría la consulta con un cliente admitido, uno vetado y otro sin segmento antes de dar por bueno el listado.

*Evidencias* `docs/bitacora/lab8/evidencia/casos/20261219T200551Z_C07_entender.txt`, `docs/bitacora/lab8/evidencia/casos/20261219T200557Z_C07_diagnosticar.txt`, `docs/bitacora/lab8/evidencia/casos/20261219T200647Z_C07_solucionar.txt`, `docs/bitacora/lab8/evidencia/casos/20261219T200651Z_C07_validar.txt`
