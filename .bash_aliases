#! /bin/bash

alias ls='ls --color=auto'
alias grep='grep --exclude-dir venv -I --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

alias emacsclient="TERM=xterm-256color emacsclient -c --alternate-editor= "
alias emacs='emacs -nw'
# Linux virtual console, not a pseudo-terminal
if [[ "$(tty)" == /dev/tty[0-9]* ]]; then
    alias emacs="TERM=xterm-256color emacs -nw"
fi

alias pdflatex='pdflatex -halt-on-error'
alias neofetch='neofetch --gtk3 off --disable memory uptime'
alias emacs-agenda='ORG_HOME="$HOME" emacs -f org-agenda-list'
alias emacs-gits='emacs -f magit-status'
emacs-gitb() {
    # A commit hash shows that commit, no argument HEAD; a PR
    # number has fewer digits than a hash.
    if [[ -z $1 || $1 =~ ^[0-9a-f]{7,40}$ ]]; then
        emacs --eval "(progn (magit-show-commit \"${1:-HEAD}\") (delete-other-windows))"
    else
        # A PR number or branch shows the PR diff against its base branch.
        local head base
        read -r head base < <(gh pr view "$1" \
            --json headRefName,baseRefName -q '.headRefName + " " + .baseRefName') || return
        # The PR branches may not be fetched yet.
        git fetch -q origin "$head" "$base" || return
        # Three dots: only the PR changes, not those merged into base since.
        emacs --eval "(progn (magit-diff-range \"origin/$base...origin/$head\") (delete-other-windows))"
    fi
}
alias emacs-term='emacs -f multi-vterm'
alias emacs-base='emacs -q -l ~/.emacs.d/standalone.el'
