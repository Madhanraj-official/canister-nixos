#USE_POWERLINE="true"
#HAS_WIDECHARS="false"
#if [[ -e /usr/share/zsh/manjaro-zsh-config ]]; then
#  source /usr/share/zsh/manjaro-zsh-config
#fi
# Use manjaro zsh prompt
#if [[ -e /usr/share/zsh/manjaro-zsh-prompt ]]; then
#  source /usr/share/zsh/manjaro-zsh-prompt
#fi
#typeset -g POWERLEVEL9K_INSTANT_PROMPT=off
# ==================================================
# ZSH VIM MODE

# Enable Vim mode
bindkey -v

# Fast ESC response
export KEYTIMEOUT=1

# Use Vim / Neovim to edit command line
export EDITOR=nvim   # change to vim if needed
export VISUAL=nvim

# ==================================================
# GENERAL SETTINGS
# ==================================================

# Start in insert mode
bindkey -M vicmd '^[' vi-cmd-mode

# ==================================================
# INSERT MODE (viins)
# ==================================================

# ---- ESC alternatives ----
bindkey -M viins 'jk' vi-cmd-mode
bindkey -M viins 'jj' vi-cmd-mode

# ---- Cursor movement (Vim-like) ----
bindkey -M viins '^h' backward-char
bindkey -M viins '^l' forward-char
bindkey -M viins '^j' down-line-or-history
bindkey -M viins '^k' up-line-or-history

# ---- Line navigation ----
bindkey -M viins '^a' beginning-of-line
bindkey -M viins '^e' end-of-line

# ---- Word navigation ----
bindkey -M viins '^[b' backward-word
bindkey -M viins '^[w' forward-word

# ---- Deletion ----
bindkey -M viins '^u' backward-kill-line
bindkey -M viins '^k' kill-line
bindkey -M viins '^w' backward-kill-word
bindkey -M viins '^?' backward-delete-char

# ---- Undo ----
bindkey -M viins '^_' undo

# ---- Paste ----
bindkey -M viins '^y' yank
bindkey -M viins '^p' yank-pop

# ---- Edit current command in Vim ----
bindkey -M viins '^v' edit-command-line

# ==================================================
# NORMAL MODE (vicmd)
# ==================================================

# ---- Line navigation ----
bindkey -M vicmd 'H' beginning-of-line
bindkey -M vicmd 'L' end-of-line
bindkey -M vicmd '0' beginning-of-line
bindkey -M vicmd '$' end-of-line

# ---- Word movement ----
bindkey -M vicmd 'w' forward-word
bindkey -M vicmd 'b' backward-word
bindkey -M vicmd 'e' forward-word-end

# ---- History navigation ----
bindkey -M vicmd 'k' up-line-or-history
bindkey -M vicmd 'j' down-line-or-history

# ---- Delete / change ----
bindkey -M vicmd 'x' delete-char
bindkey -M vicmd 'dd' kill-whole-line
bindkey -M vicmd 'cc' kill-whole-line

# ---- Yank / paste ----
bindkey -M vicmd 'yy' yank-whole-line
bindkey -M vicmd 'p' yank-pop

# ---- Undo / redo ----
bindkey -M vicmd 'u' undo
bindkey -M vicmd '^r' redo

# ---- Search history ----
bindkey -M vicmd '/' history-incremental-search-backward
bindkey -M vicmd '?' history-incremental-search-forward
bindkey -M vicmd 'n' history-search-forward
bindkey -M vicmd 'N' history-search-backward

# ---- Edit command in Vim ----
bindkey -M vicmd 'v' edit-command-line

# ---- Clear screen (like :cls) ----
clear-screen-widget() {
  clear
  zle reset-prompt
}
zle -N clear-screen-widget
bindkey -M vicmd ':' clear-screen-widget

# ==================================================
# VISUAL MODE (limited in zsh but useful)
# ==================================================

bindkey -M visual 'y' yank
bindkey -M visual 'd' kill-region

# ==================================================
# DISABLE ARROW KEYS (TRUE VIM MODE)
# ==================================================
#
# for keymap in viins vicmd; do
#   bindkey -M $keymap '^[[A' undefined-key
#   bindkey -M $keymap '^[[B' undefined-key
#   bindkey -M $keymap '^[[C' undefined-key
#   bindkey -M $keymap '^[[D' undefined-key
#   bindkey -M $keymap '^[OA' undefined-key
#   bindkey -M $keymap '^[OB' undefined-key
#   bindkey -M $keymap '^[OC' undefined-key
#   bindkey -M $keymap '^[OD' undefined-key
# done

# ==================================================
# OPTIONAL: LEADER KEY (SPACE)
# ==================================================

leader-run-make() { make }
leader-clear() { clear }

zle -N leader-run-make
zle -N leader-clear

bindkey -M vicmd ' space m' leader-run-make
bindkey -M vicmd ' space c' leader-clear

# ──────────────────────────────────────────────
# VIM MACRO
# ──────────────────────────────────────────────
alias ':q'='exit'
alias ':c'='clear'
alias ':e'='touch'
alias ':E'='nvim'
alias 'm'= 'mkdir @'

# ──────────────────────────────────────────────
# BASIC ENVIRONMENT
# ──────────────────────────────────────────────
export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"
export PAGER="less"

# ──────────────────────────────────────────────
# PATHS & PROJECTS
# ──────────────────────────────────────────────
export DEV_HOME="$HOME/dev"
export OBS_HOME="$HOME/obs"
export PATH="$DEV_HOME/bin:$PATH"
export PATH="/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# Sourced environment for openSUSE’s build tools if installed
if [ -f /etc/profile.d/obs.sh ]; then
  source /etc/profile.d/obs.sh
fi

# ──────────────────────────────────────────────
# JAVA / ANDROID DEVELOPMENT
# ──────────────────────────────────────────────
export JAVA_HOME=/usr/lib64/jvm/java-21-openjdk
export PATH=$JAVA_HOME/bin:$PATH


export ANDROID_HOME="$HOME/Android/Sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
export PATH="$ANDROID_HOME/emulator:$ANDROID_HOME/tools:$ANDROID_HOME/tools/bin:$ANDROID_HOME/platform-tools:$PATH"

export GRADLE_HOME="$HOME/.gradle"
export PATH="$GRADLE_HOME/bin:$PATH"

# ──────────────────────────────────────────────
# DEVELOPMENT ENVIRONMENTS
# ──────────────────────────────────────────────

# Python

# Node.js (via nvm)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"

# Go
export GOPATH="$HOME/go"
export PATH="$GOPATH/bin:$PATH"

# Rust
export CARGO_HOME="$HOME/.cargo"
export PATH="$CARGO_HOME/bin:$PATH"

# Dart 
export PATH="$PATH":"$HOME/.pub-cache/bin"
# Swift
# source "$HOME/.local/share/swiftly/env.sh"

# ──────────────────────────────────────────────
# DOOM EMACS
# ──────────────────────────────────────────────
export DOOMDIR="$HOME/.config/doom"
export PATH="$HOME/.emacs.d/bin:$PATH"

alias emd='emacs --daemon'
alias emc='emacsclient -c'
alias emt='emacsclient -t'
alias edoomsync='doom sync && doom build'
alias edoomdoctor='doom doctor'

# ──────────────────────────────────────────────
# GIT ALIASES
# ──────────────────────────────────────────────
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'

# ──────────────────────────────────────────────
# SHELL PROMPT
# ──────────────────────────────────────────────
autoload -Uz vcs_info
precmd() { vcs_info }
setopt prompt_subst
PROMPT='%F{cyan}%n@%m%f:%F{yellow}%~%f ${vcs_info_msg_0_}%# '
zstyle ':vcs_info:git:*' formats '(%b)'

# ──────────────────────────────────────────────
# UTILITIES & ALIASES
# ──────────────────────────────────────────────

# Basic listings
alias ls='eza --group-directories-first'
alias la='eza -a --group-directories-first'
alias lh='eza -lh --group-directories-first'
alias lt='eza -lt --group-directories-first'          # sort by time
alias lS='eza -lh --sort=size --group-directories-first' # sort by size
alias lR='eza -R --group-directories-first'          # recursive

# Tree and git
alias lT='eza -lh --tree --level=2 --group-directories-first'  # tree view
alias lg='eza -l --git --group-directories-first'              # show git status


alias '..'='cd ..'
alias '...'='cd ../../'

alias proj='cd ~/Projects'
alias tree='eza --tree --level=2 --icons --header'


# Quickly activate Python virtualenvs
alias venv='source .venv/bin/activate'

# Clean up Docker stuff
alias dclean='docker system prune -af'

# Update packages
alias zypdup='sudo zypper dup'
alias zypup='sudo zypper up'

# ──────────────────────────────────────────────
# ANDROID SHORTCUTS
# ──────────────────────────────────────────────
alias emu='emulator -avd Pixel_6_API_34'
alias gradlew='./gradlew'
alias gradleclean='./gradlew clean build'
alias devices='adb devices'
alias vite-create="bun create vite"

# ──────────────────────────────────────────────
# CUSTOM / OTHER
# ──────────────────────────────────────────────
alias lazyvim='NVIM_APPNAME=lazyvim nvim'

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
# __conda_setup="$('/home/madhanraj-official/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
# if [ $? -eq 0 ]; then
    # eval "$__conda_setup"
# else
    # if [ -f "/home/madhanraj-official/anaconda3/etc/profile.d/conda.sh" ]; then
        # . "/home/madhanraj-official/anaconda3/etc/profile.d/conda.sh"
    # else
export CONDA_PATH="/opt/anaconda/bin"
    # fi
# fi
# unset __conda_setup
# <<< conda initialize <<<

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
eval "$(flutter bash-completion)"

alias usbt="sudo modprobe rndis_host  \ sudo modprobe cdc_ether  \ sudo modprobe usbnet"


export PATH="$HOME/.dotnet/tools:$PATH"
export PATH="$HOME/.config/emacs/bin/:$PATH"
export PATH="$HOME/.nix-profile/bin/:$PATH"
export PATH="$HOME/.cache/.bun/bin:$PATH"
export PATH="$HOME/.bun/bin:$PATH"
export PATH="$HOME/.local/share/nvim/mason/bin/:$PATH"
export PATH="$PATH:$(go env GOPATH)/bin"
export PATH="$PATH:$HOME/.local/share/JetBrains/Toolbox/scripts"
alias jj=" jj --color=auto"
export $EDITOR="nvim"
eval "$(direnv hook zsh)"

# if [ -e /home/madhanraj-official/.nix-profile/etc/profile.d/nix.sh ]; then . /home/madhanraj-official/.nix-profile/etc/profile.d/nix.sh; fi # added by Nix installer
 # . ~/.nix-profile/etc/profile.d/nix.sh
eval "$(mise activate zsh --shims)"
eval "$(mise activate zsh)"
eval "$(mise completion zsh)"

alias pya="eval \"\$(poetry env activate)\""

fpath+=~/.zfunc; autoload -Uz compinit; compinit

export CHROME_EXECUTABLE="/var/lib/snapd/snap/bin/chromium"
export KUBECONFIG=~/.kube/config


# alias kubectl="microk8s kubectl"
# alias helm="microk8s helm"
# alias helm3="microk8s helm3"
# alias kubeserve="kubetail serve --kubeconfig .kube/microk8s.yaml   --port 7474 --host 127.0.0.1"
alias astronvim='NVIM_APPNAME=astronvim nvim'
alias nvchad='NVIM_APPNAME=nvchad nvim'
alias myvim='NVIM_APPNAME=myvim nvim'
alias google-chrome="chromium"


export PATH="/home/madhanraj-official/Apps/llama:$PATH"
export PATH="/home/madhanraj-official/Apps:$PATH"
alias ani="ani-cli --dub"
alias xcode="xtool"
alias ":m"="mkdir"
alias posting="posting --collection"
alias llama-chat-server="llama-server -hf Qwen/Qwen2.5-Coder-1.5B-Instruct-GGUF:Q8_0  --port 8011"
alias llama-vim-server="llama-server  --fim-qwen-1.5b-default"
alias "hyperfine-json"="hyperfine --warmup 5 --min-runs 50 --shell=none --output=pipe --time-unit millisecond --export-json"
alias "hyperfine-md"="hyperfine --warmup 5 --min-runs 50 --shell=none --output=pipe --time-unit millisecond --export-markdown"
alias "hyperfine"="hyperfine --warmup 5 --min-runs 50 --shell=none --output=pipe --time-unit millisecond"
eval "$(starship init zsh)"





alias -- ..='cd ..'
alias -- ...='cd ../..'
alias -- ....='cd ../../..'
alias -- .....='cd ../../../..'
alias -- c=clear
alias -- cat='bat --paging=never'
alias -- catp=bat
# alias -- cd=z
# alias -- cdi=zi
alias -- cg=cargo
alias -- cgb='cargo build'
alias -- cgc='cargo check'
alias -- cgr='cargo run'
alias -- cgt='cargo test'
alias -- cl=clear
alias -- cp='cp -iv'
alias -- d=docker
alias -- dc='docker compose'
alias -- dcd='docker compose down'
alias -- dcl='docker compose logs -f'
alias -- dcu='docker compose up -d'
alias -- dexec='docker exec -it'
alias -- df=duf
alias -- dimg='docker images'
alias -- dlogs='docker logs -f'
alias -- dps='docker ps'
alias -- dpsa='docker ps -a'
alias -- du=dust
alias -- find=fd
alias -- g=git
alias -- ga='git add'
alias -- gaa='git add .'
alias -- gb='git branch'
alias -- gc='git commit -m'
alias -- gcb='git checkout -b'
alias -- gco='git checkout'
alias -- gd='git diff'
alias -- gob='go build'
alias -- gor='go run .'
alias -- gpl='git pull'
alias -- gps='git push'
alias -- grb='git rebase'
alias -- grep=rg
alias -- gs='git status'
alias -- gst='git stash'
alias -- gstp='git stash pop'
alias -- h=history
alias -- htop=btop
alias -- k=kubectl
alias -- k9=k9s
alias -- kgd='kubectl get deployments'
alias -- kgn='kubectl get nodes'
alias -- kgp='kubectl get pods'
alias -- kgs='kubectl get services'
alias -- kl='kubectl logs -f'
alias -- kx='kubectl exec -it'
alias -- la='eza -a --icons'
alias -- ld=lazydocker
alias -- lg=lazygit
alias -- ll='eza -la --icons --git'
alias -- ls='eza --icons'
alias -- lt='eza --tree --level=2 --icons'
alias -- mkdir='mkdir -pv'
alias -- mv='mv -iv'
alias -- nb='npm run build'
alias -- nfc='nix flake check'
alias -- nfs='nix search nixpkgs'
alias -- nfu='nix flake update'
alias -- nhboot='nh os boot .'
alias -- nhclean='nh clean all'
alias -- nhos='nh os switch .'
alias -- ni='npm install'
alias -- nid='npm install -D'
alias -- nob='sudo nixos-rebuild build --flake .'
alias -- nos='sudo nixos-rebuild switch --flake .'
alias -- nosh='sudo nixos-rebuild switch --flake .#$(hostname)'
alias -- not='sudo nixos-rebuild test --flake .'
alias -- ns='npm start'
alias -- nt='npm test'
alias -- nxd='nix develop'
alias -- nxp='nix-shell -p'
alias -- nxr='nix run nixpkgs#'
alias -- pipin='pip install'
alias -- pipun='pip uninstall'
alias -- pn=pnpm
alias -- pnd='pnpm dev'
alias -- pni='pnpm install'
alias -- ps=procs
alias -- py=python3
alias -- rm='rm -iv'
alias -- sed=sd
alias -- top=btop
alias -- tree='eza --tree --icons'
