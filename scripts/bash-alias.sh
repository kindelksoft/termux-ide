#

alias ll='ls -l'
alias la='ls -a'
alias dir='ls -ba'
alias lla='ls -la'

alias ..='cd ..'
alias ~='cd ~'

alias cl='clear'
alias Ex='exit'

alias cthst='cat ~/.bash_history'
alias clhst='history -c'
alias srcbrc='source ~/.bashrc'

# Function to run scripts from current directory
function bs() {
    bash "./$1"
}
function bsx() {
    bash -x "./$1"
}
