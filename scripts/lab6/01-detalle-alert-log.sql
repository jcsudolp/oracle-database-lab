SET LINESIZE 200
SET PAGESIZE 100
COLUMN momento FORMAT A25
COLUMN message_text FORMAT A150 WORD_WRAPPED

SELECT TO_CHAR(
         SYS_EXTRACT_UTC(originating_timestamp),
         'YYYY-MM-DD HH24:MI:SS'
       ) AS momento,
       message_text
FROM v$diag_alert_ext
WHERE originating_timestamp >
      SYSTIMESTAMP - INTERVAL '1' DAY
  AND message_text LIKE '%ORA-%'
ORDER BY originating_timestamp DESC;

EXIT
