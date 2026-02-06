#!/bin/bash

CURRENT_TIME=$(date '+%Y-%m-%d %H:%M:%S')
USER_NAME=$USER
REPORT_FILE="report.txt"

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

echo "Введите дерикторию для проверки колличества файлов"
read dir_name

if [ -d "$dir_name" ]; then
    echo "Папка $dir_name существует"
else
    echo "Папка $dir_name не существует"
    read -p "Нажмите Enter для завершения..."
    exit 1
fi

COUNT=$(ls "$dir_name" *.txt 2>/dev/null | wc -l)

if [ "$COUNT" -eq 0 ]; then
    echo "Файлов нет"
else
    REPORT_LINE="Время: $CURRENT_TIME, Пользователь: $USER_NAME, Файлов: $COUNT"
    
    echo "$REPORT_LINE" > "$REPORT_FILE"
    
    if [ $? -eq 0 ]; then
        echo "Отчет успешно создан в $REPORT_FILE"
        echo "$REPORT_LINE"
    else
        echo "Ошибка. Код возврата: $?"
        exit 1
    fi
fi

read -p "Нажмите Enter для завершения..."