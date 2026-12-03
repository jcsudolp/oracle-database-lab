# Guardia nocturna — Laboratorio 6

## INC-601 · Bloqueo de fila en Secretaría

- **Detección:** 3 de diciembre de 2026, 16:58 UTC. Ticket de Ana García, perteneciente a Secretaría.

- **Impacto:** Imposibilidad de guardar la ficha del estudiante 101. Desde el inicio de la simulación hasta la validación final transcurrieron 11 minutos y 24 segundos.

- **Diagnóstico:**
  - 'V$SESSION': SID 176 bloqueado por SID 57.
  - 'V$LOCK': mismo recurso TX, identificado por ID1 = 262158 e ID2 = 762.
  - 'V$TRANSACTION': 1 bloque y 1 registro de undo.
  - 'V$ACTIVE_SESSION_HISTORY': persistencia del bloqueo en las muestras históricas.

- **Causa raíz:** 'APP_ACADEMIA' mantenía una transacción abierta que impedía a 'ANA_GARCIA' modificar la fila. El proceso de matrículas estaba esperando mediante 'PL/SQL lock timer' mientras conservaba el bloqueo.

- **Intervención:**

  '''sql
  ALTER SYSTEM KILL SESSION '57,52303' IMMEDIATE;
  '''

  Se termina la sesión bloqueadora, permitiendo deshacer su transacción pendiente. Cancelar únicamente el SQL no garantiza la liberación del bloqueo.

- **Validación:** La desaparición del bloqueo TX, la ausencia de transacciones pendientes en el diagnóstico, el estudiante 101 en estado 'ACTIVO' y los servicios operativos.

- **Acción preventiva:** Control de la duración de las transacciones, gestión de excepciones, uso adecuado de 'COMMIT' y 'ROLLBACK', y alertas ante bloqueos prolongados.

---

## INC-602 · Indisponibilidad del servicio academia_app

- **Detección:** 3 de diciembre de 2026, 17:12 UTC. Ticket del equipo de matrículas.

- **Impacto:** Imposibilidad de conectar mediante el servicio 'academia_app'. Desde el inicio de la simulación hasta la validación transcurrieron 86 segundos.

- **Diagnóstico:**
  - Instancia 'FREE': OPEN.
  - 'FREEPDB1': READ WRITE.
  - Servicio 'academia_app': no arrancado.
  - Listener operativo, pero sin anunciar 'academia_app'.
  - Reproducción efectiva del error 'ORA-12514'.

- **Causa raíz:** La indisponibilidad no afectaba a toda la base de datos, sino al servicio específico utilizado por la aplicación. El motivo exacto de su detención no se ha podido comprobar independientemente.

- **Intervención:**

  '''sql
  ALTER SESSION SET CONTAINER = FREEPDB1;
  EXEC DBMS_SERVICE.START_SERVICE('academia_app');
  ALTER SYSTEM REGISTER;
  ALTER PLUGGABLE DATABASE SAVE STATE;
  '''

  La recuperación exclusiva del servicio afectado, la solicitud de su registro en el listener y la conservación del estado de apertura de la PDB permiten evitar el reinicio de toda la instancia.

- **Validación:**
  - 'academia_app' arrancado.
  - Listener: READY.
  - Conexión mediante 'APP_ACADEMIA'.
  - Recuperación de 17.600 estudiantes activos.
  - Sin reiniciar Oracle ni el listener.

- **Acción preventiva:** La monitorización de los servicios activos, las pruebas de conexión desde las aplicaciones y la comprobación de su disponibilidad después de las operaciones de mantenimiento.

---

## INC-603 · Bloqueo de la cuenta APP_ACADEMIA

- **Detección:** 3 de diciembre de 2026, 17:14 UTC. Ticket del equipo de matrículas.

- **Impacto:** Imposibilidad de autenticarse mediante 'APP_ACADEMIA'. Desde el inicio de la simulación hasta la validación transcurrieron 69 segundos.

- **Diagnóstico:**
  - Error 'ORA-28000' reproducido.
  - 'ACCOUNT_STATUS': LOCKED.
  - Perfil: DEFAULT.
  - 'FAILED_LOGIN_ATTEMPTS': 10.
  - Servicio 'academia_app' operativo.

- **Causa raíz:** El estado 'LOCKED' es compatible con un bloqueo administrativo. La ejecución del script trimestral de bajas constituye una pista de que podría haberse incluido incorrectamente una cuenta de aplicación en un procedimiento destinado a usuarios nominales.

- **Intervención:**

  '''sql
  ALTER SESSION SET CONTAINER = FREEPDB1;
  ALTER USER app_academia ACCOUNT UNLOCK;
  '''

  Se desbloquea únicamente la cuenta afectada, sin modificar sus credenciales, perfil, roles ni privilegios.

- **Validación:**
  - 'ACCOUNT_STATUS': OPEN.
  - Perfil DEFAULT conservado.
  - Contraseña original operativa.
  - Conexión mediante 'academia_app'.
  - Consulta satisfactoria de 17.600 estudiantes activos.

- **Acción preventiva:** La clasificación de las cuentas según su finalidad, la separación de los usuarios nominales y las cuentas de aplicación, la revisión previa de los procedimientos de bajas y la auditoría de los bloqueos administrativos.
