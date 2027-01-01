-- ============================================================
-- Advanced ALB Project - Week 3
-- Amazon Athena DDL & Analytical Queries for ALB Access Logs
-- Main Account ID: 566520405475 | Region: us-east-1
-- ============================================================

-- 0. Create Database
CREATE DATABASE IF NOT EXISTS alb_analytics;

-- 0b. Create External Table for ALB Access Logs (RegexSerDe)
-- Note: trailing (?: .*)? absorbs newer optional ALB log fields
CREATE EXTERNAL TABLE IF NOT EXISTS alb_analytics.alb_logs (
  type string,
  time string,
  elb string,
  client_ip string,
  client_port int,
  target_ip string,
  target_port int,
  request_processing_time double,
  target_processing_time double,
  response_processing_time double,
  elb_status_code int,
  target_status_code string,
  received_bytes bigint,
  sent_bytes bigint,
  request_verb string,
  request_url string,
  request_proto string,
  user_agent string,
  ssl_cipher string,
  ssl_protocol string,
  target_group_arn string,
  trace_id string,
  domain_name string,
  chosen_cert_arn string,
  matched_rule_priority string,
  request_creation_time string,
  actions_executed string,
  redirect_url string,
  lambda_error_reason string,
  target_port_list string,
  target_status_code_list string,
  classification string,
  classification_reason string,
  conn_trace_id string
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.RegexSerDe'
WITH SERDEPROPERTIES (
  'serialization.format' = '1',
  'input.regex' = '([^ ]*) ([^ ]*) ([^ ]*) ([^ ]*):([0-9]*) ([^ ]*)[:-]([0-9]*) ([-.0-9]*) ([-.0-9]*) ([-.0-9]*) (|[-0-9]*) (-|[-0-9]*) ([-0-9]*) ([-0-9]*) \"([^ ]*) (.*) (- |[^ ]*)\" \"([^\"]*)\" ([A-Z0-9-_]+) ([A-Za-z0-9.-]*) ([^ ]*) \"([^\"]*)\" \"([^\"]*)\" \"([^\"]*)\" ([-.0-9]*) ([^ ]*) \"([^\"]*)\" \"([^\"]*)\" \"([^ ]*)\" \"([^ ]+?)\" \"([^ ]+)\" \"([^ ]*)\" \"([^ ]*)\" ?([^ ]*)?(?: .*)?'
)
LOCATION 's3://iac-full-logs-566520405475/AWSLogs/566520405475/elasticloadbalancing/us-east-1/';

-- ============================================================
-- Advanced ALB Project - Week 4
-- Final Analytics and System Verification
-- ============================================================

-- Update location if the table already exists
ALTER TABLE alb_analytics.alb_logs
SET LOCATION
's3://iac-full-logs-566520405475/AWSLogs/566520405475/elasticloadbalancing/us-east-1/';

-- Query 0: Verify access log data
SELECT *
FROM alb_analytics.alb_logs
LIMIT 10;

-- Query 1: Canary traffic distribution
SELECT
    split_part(target_group_arn, '/', 2) AS target_group,
    COUNT(*) AS request_count,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM alb_analytics.alb_logs
WHERE url_extract_path(request_url) LIKE '/app%'
    AND matched_rule_priority = '60'
    AND (
        split_part(target_group_arn, '/', 2) LIKE '%tg-ec2-v1'
        OR
        split_part(target_group_arn, '/', 2) LIKE '%tg-ec2-v2'
    )
GROUP BY split_part(target_group_arn, '/', 2)
ORDER BY request_count DESC;

-- Query 2: Average and p95 latency by backend
SELECT
    split_part(target_group_arn, '/', 2) AS target_group,
    COUNT(*) AS total_requests,
    ROUND(
        AVG(target_processing_time) * 1000,
        2
    ) AS avg_latency_ms,
    ROUND(
        approx_percentile(target_processing_time, 0.95) * 1000,
        2
    ) AS p95_latency_ms
FROM alb_analytics.alb_logs
WHERE target_processing_time >= 0
    AND target_group_arn IS NOT NULL
    AND target_group_arn <> '-'
GROUP BY split_part(target_group_arn, '/', 2)
ORDER BY avg_latency_ms ASC;

-- Query 3: HTTP status code distribution
SELECT
    elb_status_code,
    target_status_code,
    COUNT(*) AS total_requests
FROM alb_analytics.alb_logs
GROUP BY elb_status_code, target_status_code
ORDER BY total_requests DESC;

-- Query 4: Listener rule verification
SELECT
    matched_rule_priority,
    request_url,
    elb_status_code,
    COUNT(*) AS requests
FROM alb_analytics.alb_logs
GROUP BY
    matched_rule_priority,
    request_url,
    elb_status_code
ORDER BY requests DESC
LIMIT 20;

-- Query 5: Error rate by target group
SELECT
    split_part(target_group_arn, '/', 2) AS target_group,
    COUNT(*) AS total_requests,
    SUM(
        CASE
            WHEN elb_status_code BETWEEN 500 AND 599
            THEN 1 ELSE 0
        END
    ) AS error_count,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN elb_status_code BETWEEN 500 AND 599
                THEN 1 ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS error_rate_pct
FROM alb_analytics.alb_logs
WHERE target_group_arn IS NOT NULL
    AND target_group_arn <> '-'
GROUP BY split_part(target_group_arn, '/', 2)
ORDER BY error_rate_pct DESC;

-- Query 6: Daily request statistics
SELECT
    SUBSTR(time, 1, 10) AS request_date,
    COUNT(*) AS total_requests,
    SUM(
        CASE
            WHEN elb_status_code = 200
            THEN 1 ELSE 0
        END
    ) AS successful_requests,
    SUM(
        CASE
            WHEN elb_status_code BETWEEN 500 AND 599
            THEN 1 ELSE 0
        END
    ) AS error_requests
FROM alb_analytics.alb_logs
GROUP BY SUBSTR(time, 1, 10)
ORDER BY request_date DESC;