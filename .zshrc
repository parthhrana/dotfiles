# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
# NOTE: Oh My Zsh disabled for performance (Zinit used instead).
# export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load
# ZSH_THEME is unused now since Zinit manages Powerlevel10k
ZSH_THEME="powerlevel10k/powerlevel10k"
# Set list of themes to pick from when loading at random
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
zstyle ':omz:update' mode auto       # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 10

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# plugins=(git)   # handled via Zinit now

# source $ZSH/oh-my-zsh.sh   # DISABLED, Zinit is used instead

# User configuration
# export MANPATH="/usr/local/man:$MANPATH"
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

. "$HOME/.local/bin/env"

# ==================================================
# Aliases
# ==================================================
alias text='gnome-text-editor'
alias ls='ls --color'
alias c='clear'
alias pyserve='ip=$(hostname -I | awk "{print \$1}"); echo "Server started at: http://$ip:8000"; python3 -m http.server --bind $ip 8000'
alias .zshrc='sudo nano ~/.zshrc'
alias szshrc='source ~/.zshrc'
alias installed_apps='( echo "= APT Packages =" && apt list --installed 2>/dev/null && echo -e "\n= Snap Packages =" && snap list 2>/dev/null && echo -e "\n= Flatpak Packages =" && flatpak list 2>/dev/null ) > installed_apps.txt'

# ==================================================
# Daily Commands
# ==================================================
# sudo freshclam
# clamscan filename
# sudo apt update && sudo apt upgrade
# ( echo "= APT Packages =" && apt list --installed 2>/dev/null && echo -e "\n= Snap Packages =" && snap list 2>/dev/null && echo -e "\n= Flatpak Packages =" && flatpak list 2>/dev/null ) > installed_apps.txt
# sudo npm install -g @google/gemini-cli@latest
# bun upgrade
# sdkmanager --licenses , sdkmanager --version ,  sdkmanager --update

# ==================================================
# Virus Scan
# ==================================================
# virus database update : sudo freshclam
# clamscan file

# ==================================================
# Base PATH (system + user)
# ==================================================
export PATH="$HOME/.local/bin:/snap/bin:/usr/share/code/bin:$PATH"

# ==================================================
# Java (REQUIRED for Android / Gradle)
# ==================================================
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
export PATH="$JAVA_HOME/bin:$PATH"

# ==================================================
# Gradle (manual install in /opt)
# commands to manually install gradle give this to ai and change symlink
# cd /opt
# sudo wget https://services.gradle.org/distributions/gradle-8.7-bin.zip
# sudo unzip gradle-8.7-bin.zip
# sudo ln -s /opt/gradle-8.7 /opt/gradle
# ==================================================
export GRADLE_HOME=/opt/gradle
export PATH="$GRADLE_HOME/bin:$PATH"

# ==================================================
# Android SDK (BEST PRACTICE — DO NOT DEVIATE)
# from scratch installation
# mkdir -p ~/Android/cmdline-tools
# cd ~/Android
# cd ~/Android/cmdline-tools
# wget https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip
# unzip commandlinetools-linux-*.zip
# mv cmdline-tools latest
# rm commandlinetools-linux-*.zip
# ==================================================
export ANDROID_SDK_ROOT="$HOME/Android"
export ANDROID_HOME="$ANDROID_SDK_ROOT"

export PATH="$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$PATH"
export PATH="$ANDROID_SDK_ROOT/platform-tools:$PATH"
export PATH="$ANDROID_SDK_ROOT/emulator:$PATH"

# ==================================================
# Flutter (inside Android SDK tree)
# ==================================================
export FLUTTER_HOME="$ANDROID_SDK_ROOT/flutter"
export PATH="$FLUTTER_HOME/bin:$PATH"

# ==================================================
# scrcpy
# ==================================================
export SCRCPY_PATH="$HOME/scrcpy-linux-x86_64-v3.3.3"
export PATH="$SCRCPY_PATH:$PATH"

# ==================================================
# Go
# ==================================================
export GOPATH="$HOME/go"
export PATH="$GOPATH/bin:$PATH"

# ==================================================
# Herd Lite / PHP
# ==================================================
export PATH="/home/parth/.config/herd-lite/bin:$PATH"
export PHP_INI_SCAN_DIR="/home/parth/.config/herd-lite/bin:$PHP_INI_SCAN_DIR"

# ==================================================
# Misc
# ==================================================
export MOBSF_ANALYZER_IDENTIFIER="127.0.0.1:655"

# ==================================================
# Zinit
# ==================================================
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

# Source/Load zinit (ONLY ONCE)
source "${ZINIT_HOME}/zinit.zsh"

# Add in Powerlevel10k (instant prompt enabled)
typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet
zinit ice depth=1
zinit light romkatv/powerlevel10k

# Add in zsh plugins (lazy-loaded)
zinit ice wait"0" lucid
zinit light zsh-users/zsh-syntax-highlighting

zinit ice wait"0" lucid atload"_zsh_autosuggest_start"
zinit light zsh-users/zsh-autosuggestions

zinit ice wait"1" lucid
zinit light Aloxaf/fzf-tab

zinit light zsh-users/zsh-completions

# Faster compinit with caching
autoload -Uz compinit
if [[ -n ~/.zcompdump(#qN.mh+24) ]]; then
  compinit -C
else
  compinit
fi
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.zsh/cache

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Keybindings
bindkey -e

# History
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory sharehistory hist_ignore_space hist_ignore_all_dups \
       hist_save_no_dups hist_ignore_dups hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'

# Shell integrations
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# bun completions
[ -s "/home/parth/.bun/_bun" ] && source "/home/parth/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
