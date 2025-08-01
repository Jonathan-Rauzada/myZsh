# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Load Agnoster but on va l’écraser proprement après.
ZSH_THEME="agnoster"

# Plugins
plugins=(git)

# Load Oh My Zsh
source $ZSH/oh-my-zsh.sh

# Désactive user@host (inutile en local)
prompt_context() {}

# Fonction pour le dossier courant (avec couleur bleue)
prompt_dir() {
  prompt_segment blue black "%~"
}

# Fonction pour le statut Git (✓ ou ✗)
prompt_git_status() {
  if git rev-parse --is-inside-work-tree &>/dev/null; then
    if [[ -z $(git status --porcelain) ]]; then
      # propre : vert ✓
      echo "%F{green}✓%f"
    else
      # modifié : rouge ✗
      echo "%F{red}✗%f"
    fi
  fi
}

# Fonction pour afficher la branche Git (icône branch + couleur verte)
prompt_git() {
  if git rev-parse --is-inside-work-tree &>/dev/null; then
    ref=$(git symbolic-ref --short HEAD 2> /dev/null || git describe --tags --exact-match 2> /dev/null)
    prompt_segment green black " $ref"
  fi
}

# Fonction pour afficher l'environnement Python virtuel (cyan)
prompt_python_venv() {
  if [[ -n "$VIRTUAL_ENV" ]]; then
    echo "%F{cyan}($(basename $VIRTUAL_ENV))%f "
  fi
}

# Timer pour durée d'exécution de la dernière commande
preexec() {
  timer=${timer:-$EPOCHSECONDS}
}

precmd() {
  if [[ -n $timer ]]; then
    local elapsed=$(( EPOCHSECONDS - timer ))
    if (( elapsed > 1 )); then
      echo -n "%F{yellow}[$elapsed s]%f "
    fi
  fi
  timer=""
}

# Fonction pour construire le prompt final avec tous les éléments demandés
build_prompt() {
  RETVAL=$?
  # couleur dynamique : rouge si erreur sinon vert pour la flèche
  if [[ $RETVAL -ne 0 ]]; then
    arrow_color="%F{red}"
  else
    arrow_color="%F{green}"
  fi

  prompt_time         # tu avais ça avant (heure)
  prompt_dir          # dossier courant bleu
  # Ajout du statut Git (✓✗)
  echo -n "$(prompt_git_status) "
  # Ajout de l'env Python venv
  echo -n "$(prompt_python_venv)"
  # Flèche colorée dynamique
  echo -n "${arrow_color}➜%f "
  prompt_git          # branche git (toujours verte)
  prompt_end
}

# Applique le prompt custom
PROMPT='%{%f%b%k%}$(build_prompt)'

# Force l’utilisation de la bonne police Powerline/Nerd Font
export POWERLEVEL9K_MODE='nerdfont-complete'

# Astuce WSL : empêche les caractères moches dans VSCode Terminal
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

# Alias utiles (optionnel)
alias ll="ls -alh --color=auto"
alias gs="git status"
alias ga="git add"
alias gc="git commit"
alias gp="git push"

# Astuce : plus rapide sur les gros repos Git
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Recharge zsh config avec un alias rapide
alias zshreload="source ~/.zshrc"

