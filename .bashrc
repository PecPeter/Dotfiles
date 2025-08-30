#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto -a -l'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
#alias spotify='systemd-inhibit --what shutdown:sleep spotify-launcher'
alias config='/usr/bin/git --git-dir=$HOME/.cfg --work-tree=$HOME'
