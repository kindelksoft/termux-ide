#!/bin/bash

INPUT_PATH=$HOME
OUTPUT_PATH="$PROJECTS/.scripts"

FILES_TO_COPY=(
    '.bashrc'
    '.bash_profile'
    '.vim'
    '.vimrc'
    '.gitconfig'
    '.ssh'
    'init-aide.sh'
    'save-aide.sh'
    'install-ndk.sh'
    'install-cmake.sh'
    'download-cmake.sh'
)

copy_files() {

    echo 'Starting script copying..'
    echo '------------------------------------------'

    for FILE in "${FILES_TO_COPY[@]}"; do
        if [ -e "$INPUT_PATH/$FILE"  ]; then
            if [ -d "$INPUT_PATH/$FILE"  ]; then
                echo "Copying folder: '$FILE'."
                cp -ru "$INPUT_PATH/$FILE" "$OUTPUT_PATH"
            elif [ -f "$INPUT_PATH/$FILE" ]; then
                echo "Copying file: '$FILE'."
                cp -u "$INPUT_PATH/$FILE" "$OUTPUT_PATH"
            else
                echo "Link: '$FILE' - is neither a file nor a folder or does not exist."
            fi
        else
            echo "Object '$FILE' at path '$INPUT_PATH/$FILE' not found."
        fi
    done

    echo '------------------------------------------'
    echo 'Script copying finished..'
}

# Створюємо папку, якщо її не існує.
mkdir -p $OUTPUT_PATH

copy_files

