#!/bin/bash
# Список пакетів для перевірки та встановлення.
# List of packages to check and install.
PACKAGES=(
    'vim'
    'neovim'
    'mc'
    'git'
    'termux-api'
    'jg'
    'range'
)

# Список файлів і каталогів для копіювання.
# List of files and directories to copy.
FILES_TO_COPY=(
    '.bashrc'
    '.bash_profile'
    '.vim'
    '.vimrc'
    '.gitconfig'
    '.ssh'
)

FILES_TO_CHMOD=()

create_folders() {
    create_folder $TERMUX_EXTERNAL
    create_folder $TERMUX_SCRIPTS
    create_folder $TERMUX_PROJEKTS
    create_folder $TERMUX_PROJEKT_BASH
    create_folder $TERMUX_PROJEKT_ANDROID
}

pkg update
pkg upgrade
install_packages
create_folders
#copy_files
#chmod_files
#
source termux-functions.sh
#
import_config .termuxrc
# Оновлюємо поточну сесію bash.
# Updating the current bash session.
source ~/.bashrc

