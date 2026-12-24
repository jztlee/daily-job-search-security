SELECT date_trunc('hour', from_iso8601_timestamp(event_time)) AS hour,
       response_status, count(*) AS errors
FROM workers_logpush
WHERE response_status >= 500
  AND from_iso8601_timestamp(event_time) > current_timestamp - INTERVAL '7' DAY
GROUP BY 1, 2
ORDER BY hour DESC;
