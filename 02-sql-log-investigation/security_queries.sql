-- 1. Identify failed login attempts after business hours (18:00)
SELECT event_id, username, login_date, login_time, country, ip_address
FROM log_in_attempts
WHERE login_time > '18:00:00'
  AND success = FALSE;

-- 2. Detect login attempts from outside approved countries
SELECT event_id, username, login_date, country, ip_address
FROM log_in_attempts
WHERE country NOT LIKE 'GR%'
  AND country NOT LIKE 'US%';

-- 3. Join login logs with employee directory to identify affected departments
SELECT e.employee_id, e.username, e.department, e.office, l.login_date, l.login_time, l.ip_address
FROM employees AS e
INNER JOIN log_in_attempts AS l
  ON e.username = l.username
WHERE l.success = FALSE
ORDER BY l.login_date DESC, l.login_time DESC;
