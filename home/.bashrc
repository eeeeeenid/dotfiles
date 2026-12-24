# If not running interactively, don't do anything
[[ $- != *i* ]] && return

PS1="[\u@\h \w]\$ "

[[ "${TERM}" == "xterm-kitty" ]] && color_prompt=yes

alias ll="ls --color=auto -lah"
alias grep="grep --color=auto"
alias ssh="kitten ssh"

n() {
    ps -C niri > /dev/null
    if [[ "${?}" != 0 ]] then
        niri --session
    else
        echo "Niri is already running!"
    fi
}

forgejo() {
    git config user.name "enid"
    git config user.email "enid@noreply.git.enid.sh"
}

github() {
    git config user.name "Enid Brown"
    git config user.email "143949913+enidisepic@users.noreply.github.com"
}

alias rebar="killall waybar; waybar & disown"

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - bash)"


# Created by `pipx` on 2026-05-27 07:47:41
export PATH="$PATH:/home/enid/.local/bin"
