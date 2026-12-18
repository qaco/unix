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
# Shows a commit, or the changes of a branch or PR since it left its base
# (three-dot range: not the changes merged into the base since).
emacs-gitb() {
    local rev=${1:-HEAD} head base form
    # A revision that is neither a branch nor a PR number (fewer digits than
    # a hash) shows that commit: a hash, HEAD, HEAD~1 or a tag.
    if [[ ! $rev =~ ^[0-9]{1,6}$ ]] \
        && ! git show-ref -q --verify "refs/heads/$rev" \
        && ! git show-ref -q --verify "refs/remotes/$rev" \
        && git rev-parse -q --verify "$rev^{commit}" >/dev/null; then
        form="(magit-show-commit \"$rev\")"
    elif read -r head base < <(gh pr view "$rev" \
        --json headRefName,baseRefName -q '.headRefName + " " + .baseRefName' 2>/dev/null); then
        # The PR branches may not be fetched yet.
        git fetch -q origin "$head" "$base" || return
        form="(magit-diff-range \"origin/$base...origin/$head\")"
    elif git rev-parse -q --verify "$rev^{commit}" >/dev/null; then
        # A branch without a PR is compared with the remote default branch.
        form="(magit-diff-range \"origin/HEAD...$rev\")"
    else
        echo "emacs-gitb: $rev: not a commit, a branch or a PR" >&2
        return 1
    fi
    emacs --eval "(progn $form (delete-other-windows))"
}
alias emacs-term='emacs -f multi-vterm'
alias emacs-base='emacs -q -l ~/.emacs.d/standalone.el'
