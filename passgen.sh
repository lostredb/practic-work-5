#!/bin/bash

PASS_FILE="passwords.txt"
CHARSET="abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"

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

echo "Сколько паролей сгенерировать?"
read count

echo "Сколько символов в пароле?"
read length

if [[ ! "$count" =~ ^[0-9]+$ ]]; then
    echo "Ошибка: Введите число"
    read -p "Нажмите Enter для выхода..."
    exit 1
fi

for (( i=1; i<=count; i++ ))
do
    password=""
    for (( j=1; j<=length; j++ ))
    do
        letter_index=$(( RANDOM % ${#CHARSET} ))
        password+="${CHARSET:$letter_index:1}"
    done
    
    echo "Пароль $i: $password" >> "$PASS_FILE"
done

if [ $? -eq 0 ]; then
    echo "--- Содержимое файла $PASS_FILE ---"
    cat "$PASS_FILE"
else
    echo "Произошла ошибка при записи. Код возврата: $?"
fi

read -p "Нажмите Enter для завершения..."
