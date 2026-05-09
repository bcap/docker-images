export ZSH="$HOME/.oh-my-zsh"
source $ZSH/oh-my-zsh.sh

function _prompt() {
    local EXIT_CODE="$?"
    local EXIT_CODE_OK_C=${FG[240]}
    local EXIT_CODE_NOK_C=${FG[009]}
    local EXIT_CODE_C="$EXIT_CODE_OK_C"
    if [[ ! "$EXIT_CODE" -eq 0 ]]; then
        EXIT_CODE_C="$EXIT_CODE_NOK_C"
    fi

    local DATE="$(date +%H:%M:%S)"
    local DATE_C=${FG[247]}

    local USER="%n"
    local USER_C=${FG[208]}

    local AT="@"
    local AT_C=${FG[034]}

    local HOSTNAME="%m"
    local HOSTNAME_C=${FG[208]}

    local CWD="%~"
    local CWD_C=${FG[034]}

    local SHELL_MARKER="%#"
    local SHELL_MARKER_C=${FG[255]}

    echo -e -n "${EXIT_CODE_C}${EXIT_CODE} ${DATE_C}${DATE} ${USER_C}${USER}${AT_C}${AT}${HOSTNAME_C}${HOSTNAME} ${CWD_C}${CWD}\n"
    echo -e -n "${SHELL_MARKER_C}${SHELL_MARKER} "
}
setopt PROMPT_SUBST
PROMPT='$(_prompt)'
