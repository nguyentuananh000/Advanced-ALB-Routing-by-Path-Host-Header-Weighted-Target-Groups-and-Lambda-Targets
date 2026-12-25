
#!/bin/bash

# Advanced ALB Project - Week 3
# Usage: bash scripts/test_routing.sh <ALB-DNS>

if [ -z "$1" ]; then
    echo "Usage: bash scripts/test_routing.sh <ALB-DNS>"
    exit 1
fi

ALB="${1#http://}"
ALB="http://${ALB%/}"

TOTAL=200
V1=0
V2=0
ERRORS=0

echo "===== ADVANCED ALB - WEEK 3 ====="
echo "Date: $(date)"
echo "Region: us-east-1"
echo "ALB: $ALB"

echo ""
echo "[1] DEFAULT ROUTING"
curl -fsS --max-time 5 "$ALB/"
echo ""

echo ""
echo "[2] HEADER ROUTING"
curl -fsS --max-time 5 -H "X-Canary: true" "$ALB/"
echo ""

echo ""
echo "[3] HOST ROUTING"
curl -fsS --max-time 5 -H "Host: ecs.lab.local" "$ALB/"
echo ""

echo ""
echo "[4] QUERY ROUTING"
curl -fsS --max-time 5 "$ALB/?backend=lambda"
echo ""

echo ""
echo "[5] PATH ROUTING - ECS"
curl -fsS --max-time 5 "$ALB/ecs"
echo ""

echo ""
echo "[6] PATH ROUTING - LAMBDA"
curl -fsS --max-time 5 "$ALB/lambda"
echo ""

echo ""
echo "[7] WEIGHTED CANARY 90/10"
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

echo ""
echo "===== CANARY TEST RESULTS ====="
echo "Total requests: $TOTAL"

printf "EC2 V1: %d (%.1f%%)\n" "$V1" "$(awk -v n="$V1" -v t="$TOTAL" 'BEGIN {print n*100/t}')"
printf "EC2 V2: %d (%.1f%%)\n" "$V2" "$(awk -v n="$V2" -v t="$TOTAL" 'BEGIN {print n*100/t}')"
echo "Errors: $ERRORS"

echo ""
echo "[8] GENERATE TRAFFIC FOR LOGS & CLOUDWATCH"

for ((i=1; i<=10; i++)); do
    curl -sS --max-time 5 -o /dev/null "$ALB/"
    curl -sS --max-time 5 -o /dev/null -H "X-Canary: true" "$ALB/"
    curl -sS --max-time 5 -o /dev/null -H "Host: ecs.lab.local" "$ALB/"
    curl -sS --max-time 5 -o /dev/null "$ALB/?backend=lambda"
    curl -sS --max-time 5 -o /dev/null "$ALB/ecs"
    curl -sS --max-time 5 -o /dev/null "$ALB/lambda"
    curl -sS --max-time 5 -o /dev/null "$ALB/unknown-path"
done

echo "Additional traffic: 70 request attempts"
echo "Total request attempts: 276"
echo "===== END OF WEEK 3 TEST ====="
