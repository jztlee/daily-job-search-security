SELECT event_time, actor_id, route, outcome, source_ip
FROM workers_logpush
WHERE outcome = 'denied'
  AND event_time > current_timestamp - INTERVAL '24' HOUR
ORDER BY event_time DESC;
