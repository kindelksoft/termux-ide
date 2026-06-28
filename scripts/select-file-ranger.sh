#!/bin/bash

# Код #1: Виправлений вибір файлу через ranger
select_file_with_ranger() {
    local temp_file
    temp_file=$(mktemp)

    # Використовуємо /dev/tty, щоб ranger мав доступ до екрана
    # 0<&0 1>&1 2>&2 перенаправляє потоки так, щоб інтерфейс був видимим
    ranger --choosefile="$temp_file" < /dev/tty > /dev/tty 2>&1

    if [[ -s "$temp_file" ]]; then
        local selected_path
        selected_path=$(cat "$temp_file")
        rm -f "$temp_file"
        
        echo "$selected_path"
    else
        rm -f "$temp_file"
        return 1
    fi
}

# Виклик функції
file_path=$(select_file_with_ranger)

if [[ $? -eq 0 ]]; then
    echo "Ви обрали: $file_path"
else
    echo "Вибір скасовано."
fi

