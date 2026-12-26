#!/bin/bash

# Backend Health Monitoring Script
# Assignment 02 - Cloud Computing

LOG_FILE="$HOME/backend-health.log"

BACKENDS=(
    "10.0.10.62"
    "10.0.10.197"
    "10.0.10.107"
)

while true
do
    echo "========================================" | tee -a "$LOG_FILE"
    echo "Health Check Time: $(date)" | tee -a "$LOG_FILE"

    for IP in "${BACKENDS[@]}"
    do
        HTTP_STATUS=$(curl -sS --connect-timeout 5 \
            -o /dev/null -w "%{http_code}" "http://$IP/" 2>/dev/null || true)

        if [ "$HTTP_STATUS" = "200" ]; then
            echo "Backend $IP: UP (HTTP 200)" | tee -a "$LOG_FILE"
        else
            echo "ALERT: Backend $IP: DOWN (HTTP ${HTTP_STATUS:-000})" | tee -a "$LOG_FILE"
        fi
    done

    sleep 30
done
