#!/bin/bash

# Function to select a file using nnn and get its path
select_file_with_nnn() {
    local temp_file
    temp_file=$(mktemp)

    # Run nnn in selection mode, saving the result to a temp file
    nnn -p "$temp_file"

    if [[ -s "$temp_file" ]]; then
        local selected_path
        selected_path=$(cat "$temp_file")
        rm -f "$temp_file"
        
        # Return the path to the caller
        echo "$selected_path"
    else
        rm -f "$temp_file"
        echo "Error: No file was selected."
        return 1
    fi
}

# Main execution logic
main() {
    local file_path
    file_path=$(select_file_with_nnn)

    if [[ $? -eq 0 ]]; then
        echo "Successfully received path: $file_path"
        # Inside the script, you can now use the variable $file_path
    fi
}

main

