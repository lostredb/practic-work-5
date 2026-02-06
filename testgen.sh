#!/bin/bash

EXTENSION=".log"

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

echo "Введите колличество файлов"
read file_count

if ((file_count < 1)); then
    echo "Количество файлов должно быть больше или равно 1"
    read -p "Нажмите Enter, для завершения скрипта..."
    exit 1
fi

echo "Введите дерикторию для создания файлов"
read dir_name

if ((${#dir_name} < 1)); then
    echo "Дериктория должна быть больше или равно 1"
    read -p "Нажмите Enter, для завершения скрипта..."
    exit 1
fi

if [ -d "$dir_name" ]; then
    echo "Папка $dir_name существует"
else
    mkdir -p "$dir_name"
    echo "Папка $dir_name создана"
fi

for ((i=1; i<=file_count; i++)); do
    echo "Создание файла с именем $dir_name/file$i.$EXTENSION"
    echo "Файл $i" > "$dir_name/file$i.$EXTENSION"
    echo "Создан в: $(date +%Y-%m-%d_%H:%M:%S)" >> "$dir_name/file$i.$EXTENSION"
    touch -m -d "10 days ago" "$dir_name/file$i.$EXTENSION"
done

echo "Список созданных файлов:"
ls "$dir_name"

read -p "Нажмите Enter, для завершения скрипта..."