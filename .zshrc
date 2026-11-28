# ====== PATH ======
# Homebrew (macOS Apple Silicon) — ajouté seulement s'il est installé
[ -d /opt/homebrew/bin ] && export PATH="$PATH:/opt/homebrew/bin"
# pipx — doit précéder le garde fd du bloc FZF ci-dessous (fd y est
# installé par install_linux.sh sur Debian)
export PATH="$PATH:$HOME/.local/bin"

# ====== Oh My Zsh ======
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="bira"

# ====== FZF (fuzzy finder) ======
# Les réglages FZF_* doivent précéder le chargement d'oh-my-zsh (plugin fzf).
# FZF_BASE n'est pas nécessaire : le plugin intègre fzf >= 0.48 via `fzf --zsh`,
# et détecte lui-même /opt/homebrew/opt/fzf pour les versions plus anciennes.
# fd pour Ctrl-T (fichiers) et Alt-C (dossiers) — seulement si fd est installé ;
# sinon FZF_DEFAULT_COMMAND retombe sur rg/ag et Ctrl-T/Alt-C sur le walker de fzf.
if command -v fd >/dev/null 2>&1; then
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
fi
export FZF_COMPLETION_TRIGGER='**'

plugins=(git fzf zsh-completions zsh-autosuggestions zsh-syntax-highlighting)
source "$ZSH/oh-my-zsh.sh"

# ====== Alias ======
alias vim="nvim"
alias mp-dl="yt-dlp -f bestaudio -x --audio-format mp3 --audio-quality 0 --add-metadata --embed-thumbnail"

# ====== PATH supplémentaires ======
export PATH="$PATH:$HOME/.gem/ruby/2.6.0/bin"

# rbenv — initialisé seulement s'il est présent
export PATH="$HOME/.rbenv/bin:$PATH"
if command -v rbenv >/dev/null 2>&1; then
  eval "$(rbenv init -)"
fi

# ====== Navigation rapide ======
# Zoxide (mieux que z) : "z foo" ou juste "z" pour fuzzy
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi

setopt correct

# ====== Bandeau système ======
# Uniquement dans un terminal de premier niveau. Le filtre SHLVL + TMUX
# couvre tmux (même lancé hors shell) et les shells imbriqués ou lancés
# par des outils ; il laisse passer un shell où TMUX est vide et où SHLVL
# vaut 1 (docker exec, sudo -i).
if [[ $SHLVL -eq 1 && -z $TMUX ]] && command -v fastfetch >/dev/null 2>&1; then
  fastfetch
fi

# ====== Config locale (spécifique à chaque machine, non versionnée) ======
if [ -f ~/.zshrc.local ]; then
  source ~/.zshrc.local
fi
