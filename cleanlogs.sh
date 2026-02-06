#!/bin/bash

LOG_DIR="./logs"
REPORT_FILE="cleanup_report.txt"
DAYS=7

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

if [ ! -d "$LOG_DIR" ] || [ -z "$(ls -A "$LOG_DIR" 2>/dev/null)" ]; then
    echo "Логов нет или папка не найдена"
    read -p "Нажмите Enter, для завершения скрипта..."
    exit 0
fi

echo "Список файлов в папке $LOG_DIR:"
FILES=$(find "$LOG_DIR" -name "*.log" -type f -mtime +$DAYS)

COUNT=$(find "$LOG_DIR" -name "*.log" -type f -mtime +$DAYS | wc -l)

find "$LOG_DIR" -name "*.log" -type f -mtime +$DAYS -delete

if [ $? -eq 0 ]; then
    CURRENT_DATE=$(date '+%Y-%m-%d %H:%M:%S')
    echo "Очистка завершена в [$CURRENT_DATE], удалено $COUNT файлов" > "$REPORT_FILE"
    echo "Удаленные файлы в папке $LOG_DIR:" >> "$REPORT_FILE"
    echo "$FILES" >> "$REPORT_FILE"
    echo "Очистка выполнена успешно. Удалено файлов: $COUNT"
else
    echo "Ошибка очистки. Код возврата: $?"
    read -p "Нажмите Enter, для завершения скрипта..."
    exit 1
fi

read -p "Нажмите Enter, для завершения скрипта..."