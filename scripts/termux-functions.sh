#!/bin/bash

# This function securely sources an external file after checking its existence and readability.
# Arguments:
#   $1 - Path to the file to be imported
import_config() {
    local file_path="$1"

    # Check if the file path argument is provided
    if [[ -z "$file_path" ]]; then
        echo "[ERROR] No file path provided to import_config function." >&2
        return 1
    fi

    # Check if the file exists and is a regular file
    if [[ ! -f "$file_path" ]]; then
        echo "[ERROR] Configuration file not found: $file_path" >&2
        exit 1
    fi

    # Check if the file is readable
    if [[ ! -r "$file_path" ]]; then
        echo "[ERROR] Configuration file is not readable: $file_path" >&2
        exit 1
    fi

    # Source the file securely
    # shellcheck disable=SC1090
    if source "$file_path"; then
        echo "[INFO] Successfully imported: $file_path"
    else
        echo "[ERROR] Failed to source file: $file_path" >&2
        exit 1
    fi
}

# Копіює файли та каталоги.
# Copies files and directories.
copy_files() {

    echo 'Starting script copying..'
    echo '------------------------------------------'

    for FILE in "${FILES_TO_COPY[@]}"; do
        if [ -e "$INPUT_PATH/$FILE"  ]; then
            if [ -d "$INPUT_PATH/$FILE"  ]; then
                echo "Copying folder: '$FILE'."
                # Копіюємо каталог рекурсивно.
                # Copying the directory recursively.
                cp -ru "$INPUT_PATH/$FILE" "$OUTPUT_PATH"
            elif [ -f "$INPUT_PATH/$FILE" ]; then
                echo "Copying file: '$FILE'."
                # Копіюємо файл.
                # Copying the file.
                cp -u "$INPUT_PATH/$FILE" "$OUTPUT_PATH"
                # Встановлюємо дозвіл на виконання для скриптів.
                # Setting execute permission for scripts.
                if [[ !  "$FILE" =~ ^\. ]]; then
                    chmod +x "$OUTPUT_PATH/$FILE"
                fi
            else
                echo "Link: '$FILE' - is neither a file."
            fi
            else
                echo "Object '$FILE' at path '$INPUT_PATH/$FILE'."
        fi
    done

    echo '------------------------------------------'
    echo 'Script copying finished..'
}

# Функція додає дозвіл на виконання (+x) для всіх файлів зі списку FILES_TO_COPY.
# The function adds execute permissions (+x) to all files in the FILES_TO_COPY list.
chmod_files() {
    for FILE in "${FILES_TO_CHMOD[@]}"; do
        if [ -f "$FILE" ]; then
            echo "Додаю дозвіл на виконання для '$FILE'..."
            chmod +x "$FILE"
        else
            echo "Помилка: Файл '$FILE' не існує або це не файл."
        fi
    done
}

# Platform-independent function to create a directory with permission checks and advanced diagnostics
create_folder() {
    local folder_path="$1"
    local parent_dir

    # Validate that the argument is not empty
    if [ -z "$folder_path" ]; then
        echo "[ERROR] Missing argument: Folder path is required." >&2
        return 1
    fi

    # Check if the target directory already exists
    if [ -d "$folder_path" ]; then
        echo "[INFO] Target directory already exists: $folder_path"
        return 0
    fi

    # Extract the parent directory path to verify write permissions
    parent_dir=$(dirname "$folder_path")

    # Check if the parent directory exists and is writable
    if [ ! -w "$parent_dir" ]; then
        echo "[ERROR] Cannot create directory. Parent path '$parent_dir' is not writable or does not exist." >&2
        return 1
    fi

    echo "[DEBUG] Parent directory '$parent_dir' is writable. Proceeding with creation."
    echo "[DEBUG] Executing: mkdir -p '$folder_path'"

    # Attempt to create the folder
    if mkdir -p "$folder_path" 2>/dev/null; then
        echo "[INFO] Successfully created directory structure: $folder_path"
        return 0
    else
        echo "[ERROR] Execution failed: System rejected mkdir operation for '$folder_path'." >&2
        return 1
    fi
}

