-- Advanced ALB Project
-- Basic Athena queries for ALB Access Logs

-- 1. View access logs
SELECT *
FROM alb_logs
LIMIT 20;

-- 2. Count total requests
SELECT COUNT(*) AS total_requests
FROM alb_logs;

-- 3. Count requests by HTTP status code
SELECT elb_status_code, COUNT(*) AS total
FROM alb_logs
GROUP BY elb_status_code
ORDER BY total DESC;

-- 4. Check server errors (5xx)
SELECT *
FROM alb_logs
WHERE elb_status_code BETWEEN 500 AND 599;

-- 5. Calculate average target response time
SELECT AVG(target_processing_time) AS avg_response_time
FROM alb_logs
WHERE target_processing_time >= 0;

-- 6. Analyze traffic distribution by target group
SELECT target_group_arn, COUNT(*) AS total_requests
FROM alb_logs
GROUP BY target_group_arn
ORDER BY total_requests DESC;