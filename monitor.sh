#!/usr/bin/env bash
set -euo pipefail

readonly URL="http://localhost:8080"
readonly LOG_FILE="monitor.log"

TIMESTAMP=$(date +'%Y-%m-%d %H:%M:%S')
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")
RAM_USED=$(free -m | awk '/Mem:/ {print $3}')
DISK_USED=$(df -h | awk 'NR==2 {print $5}')

if [[ "$HTTP_CODE" -eq 200 ]]; then
   LOG_LINE="[$TIMESTAMP] [SUCCESS] Website $URL is UP ($HTTP_CODE) | RAM Used: ${RAM_USED}MB | Disk Used: $DISK_USED"
else
    LOG_LINE="[$TIMESTAMP] [ERROR] Website $URL is DOWN ($HTTP_CODE) | RAM Used: ${RAM_USED}MB | Disk Used: $DISK_USED"
fi

echo "$LOG_LINE" | tee -a "$LOG_FILE"
