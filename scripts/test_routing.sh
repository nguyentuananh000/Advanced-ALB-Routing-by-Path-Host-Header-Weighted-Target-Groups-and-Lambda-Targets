#!/bin/bash

# Advanced ALB Project - Week 4
# End-to-End Routing, Canary and Security Testing
#
# Usage:
# bash scripts/test_routing.sh ALB-DNS EC2-V1-IP EC2-V2-IP [ECS-PUBLIC-IP]

if [ -z "$1" ]; then
    echo "Usage: bash scripts/test_routing.sh ALB-DNS EC2-V1-IP EC2-V2-IP [ECS-PUBLIC-IP]"
    exit 1
fi

ALB="${1#http://}"
ALB="http://${ALB%/}"

EC2_V1_IP="${2:-}"
EC2_V2_IP="${3:-}"
ECS_IP="${4:-}"

TOTAL=200
V1=0
V2=0
ERRORS=0
PASS=0
FAIL=0
SKIP=0

echo "========================================"
echo " ADVANCED ALB - WEEK 4 FINAL TEST"
echo "========================================"
echo "Date: $(date)"
echo "Region: us-east-1"
echo "ALB: $ALB"

# Routing verification function
check_route() {
    local NAME="$1"
    local EXPECTED="$2"
    shift 2

    echo ""
    echo "[$NAME]"

    if RESPONSE=$(curl -fsS --max-time 10 "$@"); then
        echo "$RESPONSE"

        if [[ "$RESPONSE" == *"$EXPECTED"* ]]; then
            echo "Result: PASS"
            ((PASS++))
        else
            echo "Result: FAIL - Unexpected backend"
            ((FAIL++))
        fi
    else
        echo "Result: FAIL - Request failed"
        ((FAIL++))
    fi
}

# 1. Default Routing
check_route \
    "1. DEFAULT ROUTING" \
    "ec2-v1" \
    "$ALB/"

# 2. Header Routing
check_route \
    "2. HEADER ROUTING" \
    "ec2-v2" \
    -H "X-Canary: true" \
    "$ALB/"

# 3. Host Routing
check_route \
    "3. HOST ROUTING" \
    "ECS Fargate" \
    -H "Host: ecs.lab.local" \
    "$ALB/"

# 4. Query Routing
check_route \
    "4. QUERY ROUTING" \
    "AWS Lambda" \
    "$ALB/?backend=lambda"

# 5. ECS Path Routing
check_route \
    "5. PATH ROUTING - ECS" \
    "ECS Fargate" \
    "$ALB/ecs"

# 6. Lambda Path Routing
check_route \
    "6. PATH ROUTING - LAMBDA" \
    "AWS Lambda" \
    "$ALB/lambda"

# 7. Weighted Canary Testing
echo ""
echo "[7. WEIGHTED CANARY 90/10]"
echo "Testing $TOTAL requests..."

for ((i=1; i<=TOTAL; i++)); do

    if RESPONSE=$(curl -fsS --max-time 5 "$ALB/app"); then

        if [[ "$RESPONSE" == *'"ec2-v1"'* ]]; then
            ((V1++))

        elif [[ "$RESPONSE" == *'"ec2-v2"'* ]]; then
            ((V2++))

        else
            ((ERRORS++))
        fi

    else
        ((ERRORS++))
    fi

done

V1_PERCENT=$(awk -v n="$V1" -v t="$TOTAL" \
    'BEGIN {printf "%.2f", n*100/t}')

V2_PERCENT=$(awk -v n="$V2" -v t="$TOTAL" \
    'BEGIN {printf "%.2f", n*100/t}')

echo ""
echo "===== CANARY TEST RESULTS ====="
echo "Expected ratio: 90/10"
echo "Total requests: $TOTAL"
echo "EC2 V1: $V1 ($V1_PERCENT%)"
echo "EC2 V2: $V2 ($V2_PERCENT%)"
echo "Errors: $ERRORS"

# Allow a 5 percentage point deviation
if [ "$ERRORS" -eq 0 ] && \
    [ "$V1" -ge 170 ] && [ "$V1" -le 190 ]; then

    echo "Canary Result: PASS"
    ((PASS++))
else
    echo "Canary Result: FAIL - Review distribution"
    ((FAIL++))
fi

# 8. Direct backend access testing
echo ""
echo "[8. SECURITY GROUP CHAINING]"

check_direct_access() {

    local NAME="$1"
    local IP="$2"

    echo ""
    echo "Testing direct access: $NAME"

    if [ -z "$IP" ]; then
        echo "Result: SKIP - Public IP not provided"
        ((SKIP++))
        return
    fi

    HTTP_CODE=$(curl \
        -s \
        --connect-timeout 5 \
        --max-time 8 \
        -o /dev/null \
        -w "%{http_code}" \
        "http://$IP/")

    CURL_STATUS=$?

    if [ "$CURL_STATUS" -eq 28 ] && \
        [ "$HTTP_CODE" = "000" ]; then

        echo "HTTP Code: 000"
        echo "Result: PASS - Direct connection timed out"
        ((PASS++))

    elif [ "$HTTP_CODE" != "000" ]; then

        echo "HTTP Code: $HTTP_CODE"
        echo "Result: FAIL - Backend reachable directly"
        ((FAIL++))

    else
        echo "Result: INCONCLUSIVE - Connection failed"
        ((SKIP++))
    fi
}

check_direct_access "EC2 V1" "$EC2_V1_IP"
check_direct_access "EC2 V2" "$EC2_V2_IP"
check_direct_access "ECS Fargate" "$ECS_IP"

echo ""
echo "Verify access through ALB"

check_route \
    "ALB ACCESS AFTER SECURITY TEST" \
    "ec2-v1" \
    "$ALB/"

# 9. Generate additional traffic
echo ""
echo "[9. GENERATE TRAFFIC FOR LOGS]"

for ((i=1; i<=10; i++)); do

    curl -s --max-time 5 -o /dev/null "$ALB/"

    curl -s --max-time 5 -o /dev/null \
        -H "X-Canary: true" "$ALB/"

    curl -s --max-time 5 -o /dev/null \
        -H "Host: ecs.lab.local" "$ALB/"

    curl -s --max-time 5 -o /dev/null \
        "$ALB/?backend=lambda"

    curl -s --max-time 5 -o /dev/null "$ALB/ecs"

    curl -s --max-time 5 -o /dev/null "$ALB/lambda"

    curl -s --max-time 5 -o /dev/null "$ALB/unknown-path"

done

echo "Additional traffic: 70 request attempts"

# 10. Final summary
echo ""
echo "========================================"
echo " FINAL TEST SUMMARY"
echo "========================================"
echo "PASS: $PASS"
echo "FAIL: $FAIL"
echo "SKIP/INCONCLUSIVE: $SKIP"
echo "Canary requests: $TOTAL"
echo "Canary errors: $ERRORS"

if [ "$FAIL" -gt 0 ]; then
    echo "Overall result: FAIL"
    exit 1
elif [ "$SKIP" -gt 0 ]; then
    echo "Overall result: PARTIAL PASS"
    exit 2
else
    echo "Overall result: PASS"
    exit 0
fi
