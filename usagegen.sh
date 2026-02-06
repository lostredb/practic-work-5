#!/bin/bash

REPORTS_DIR="./reports"
REPORT_FILE="usage_report.txt"

echo '
 _____         __________    ___________
 |   |        /  ______  \  /   _______/
 |   |        | /      \ |  |   |
 |   |        | |      | |  |   |_____
 |   |        | |      | |  \______    \
 |   |        | |      | |         \   |
 |   |_____   | |      | |         |   |
 |         |  | \______/ |   _____/   /
 \________/   \__________/  |________/
 
       --- L O S T R E D B ---
'
if [ ! -d "$REPORTS_DIR"]; then
    mkdir -p "$REPORTS_DIR" || { echo "Ошибка создания папки $REPORTS_DIR"; exit 1; }
fi

echo "Мониторинг запущен, для его останова нажмите Ctrl+C"

while true; do
    CURRENT_TIME=$(date '+%Y-%m-%d %H:%M:%S')
    LOAD=$(procps uptime)
    
    FREE_MEM_MB=$(free -m 2>/dev/null | awk '/Mem:/ {print $4}')
    
    FREE_MEM_MB=${FREE_MEM_MB:-999}

    {
        echo "------------------------------------------"
        echo "Время: $CURRENT_TIME | Пользователь: $USER"
        echo "Загрузка (uptime): $LOAD"
        echo "Свободная память: ${FREE_MEM_MB}MB"
    } >> "$REPORT_FILE"

    if [ "$FREE_MEM_MB" -lt 500 ]; then
        echo "[$CURRENT_TIME] ВНИМАНИЕ: Мало памяти ($FREE_MEM_MB MB)!"
    fi

    sleep 10
done
