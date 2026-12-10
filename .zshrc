# ------------------------------------------------------------
# Environment
# ------------------------------------------------------------
export EDITOR="micro"
export STARSHIP_CONFIG="$HOME/.config/starship/config.toml"

# ------------------------------------------------------------
# Starship
# ------------------------------------------------------------
eval "$(starship init zsh)"

# ------------------------------------------------------------
# Case-insensitive autocompletion
# ------------------------------------------------------------
autoload -U compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z} m:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' menu select
compinit

# ------------------------------------------------------------
# Plugins
# ------------------------------------------------------------
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ------------------------------------------------------------
# edit-command-line (^X^E)
# ------------------------------------------------------------
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^x^e' edit-command-line

# ------------------------------------------------------------
# Atuin (local only, see ~/.config/atuin/config.toml)
# ------------------------------------------------------------
unset HISTFILE
HISTSIZE=0
SAVEHIST=0
eval "$(atuin init zsh)"

# ------------------------------------------------------------
# Aliases
# ------------------------------------------------------------
alias home="clear;cd"
alias ..="cd .."
alias m="micro"

ezaargs="-algOB --group --color=always"
alias l="eza $ezaargs"
alias li="eza $ezaargs --icons=always"
alias lt="eza $ezaargs --recurse --tree --level=2 --ignore-glob='node_modules|.git'"
alias lti="eza $ezaargs --recurse --tree --level=2 --ignore-glob='node_modules|.git' --icons=always"
alias lta="eza $ezaargs --recurse --tree --level=2"

alias fd="fdfind"
alias f="fdfind -Hia --exclude .git --exclude node_modules"

# ------------------------------------------------------------
# Package management
# ------------------------------------------------------------
update()  { sudo apt update && apt list --upgradable; }
upgrade() {
    sudo apt full-upgrade && sudo apt autoremove
    [[ -f /var/run/reboot-required ]] && echo "Reboot required: sudo reboot"
}
