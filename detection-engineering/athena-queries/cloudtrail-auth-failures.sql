SELECT eventtime, eventname, sourceipaddress, errorcode, useridentity.type
FROM cloudtrail_logs
WHERE eventname IN ('ConsoleLogin', 'AssumeRoleWithWebIdentity')
  AND (errorcode IS NOT NULL OR responseelements.loginresult = 'Failure')
  AND from_iso8601_timestamp(eventtime) > current_timestamp - INTERVAL '1' DAY
ORDER BY eventtime DESC;
