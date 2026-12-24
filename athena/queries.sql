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
LOCATION 's3://advanced-alb-logs-566520405475/AWSLogs/566520405475/elasticloadbalancing/us-east-1/';

-- ============================================================
-- Query 1: Verify Canary 90/10 traffic distribution on /app
-- ============================================================
SELECT
  split_part(target_group_arn, '/', 2) AS target_group,
  COUNT(*) AS request_count,
  ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM alb_analytics.alb_logs
WHERE request_url LIKE '%/app%'
GROUP BY split_part(target_group_arn, '/', 2)
ORDER BY request_count DESC;

-- ============================================================
-- Query 2: Compare Avg & p95 latency (ms) across EC2, ECS, Lambda
-- ============================================================
SELECT
  split_part(target_group_arn, '/', 2) AS target_group,
  COUNT(*) AS total_requests,
  ROUND(AVG(target_processing_time) * 1000, 2) AS avg_latency_ms,
  ROUND(approx_percentile(target_processing_time, 0.95) * 1000, 2) AS p95_latency_ms
FROM alb_analytics.alb_logs
WHERE target_processing_time >= 0
GROUP BY split_part(target_group_arn, '/', 2)
ORDER BY avg_latency_ms ASC;

-- ============================================================
-- Query 3: HTTP status code distribution (200, 404, 5xx)
-- ============================================================
SELECT
  elb_status_code,
  target_status_code,
  COUNT(*) AS total_requests
FROM alb_analytics.alb_logs
GROUP BY elb_status_code, target_status_code
ORDER BY total_requests DESC;

-- ============================================================
-- Query 4: Top requested URLs & matched Listener Rule priority
-- ============================================================
SELECT
  matched_rule_priority,
  request_url,
  elb_status_code,
  COUNT(*) AS requests
FROM alb_analytics.alb_logs
GROUP BY matched_rule_priority, request_url, elb_status_code
ORDER BY requests DESC
LIMIT 10;
