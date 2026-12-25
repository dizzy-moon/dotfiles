setopt hist_expire_dups_first # delete duplicates first when HISTFILE size exceeds HISTSIZE
setopt hist_save_no_dups      # stop keeping duplicates
setopt hist_ignore_dups       # ignore duplicated commands history list
setopt hist_ignore_all_dups   # ignore duplicated commands history list
setopt hist_find_no_dups      # ignore duplicated commands during search
setopt hist_ignore_space      # ignore commands that start with space
setopt hist_reduce_blanks     # remove extra whitespace
setopt hist_verify            # show command with history expansion to user before running it
setopt share_history          # share command history data
setopt auto_cd                # change directory just by typing its name
setopt cd_silent              # quiet cd
setopt auto_pushd             # cd pushes old dir on stack
setopt pushd_silent           # quiet pushd
setopt pushd_ignore_dups      # unique dirs on stack
setopt magic_equal_subst      # enable filename expansion for arguments of the form ‘anything=expression’
setopt no_nomatch             # hide error message if there is no match for the pattern
setopt notify                 # report the status of background jobs immediately
setopt extended_glob          # treat ^ and # as patterns
setopt dot_glob               # include files that start with a dot
setopt numeric_glob_sort      # sort filenames numerically when it makes sense
setopt prompt_subst           # enable command substitution in prompt
unsetopt flow_control         # ^S (stop) ^Q (start) control flow of data to terminal. unused

bindkey -v # vi key bindings
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey -M vicmd v edit-command-line
bindkey ' ' magic-space          # do history expansion on space
bindkey '^[[3~' delete-char      # delete
bindkey '^[[1;5C' forward-word   # ctrl + ->
bindkey '^[[1;5D' backward-word  # ctrl + <-
bindkey '^[[H' beginning-of-line # home
bindkey '^[[F' end-of-line       # end

if [ "$TERM" = "linux" ]; then
    # Format: \e]P[hex_index][6-digit-hex]
  printf %b '\e]P015161e' # 0: Black (Background)
  printf %b '\e]P1e43937' # 1: Red
  printf %b '\e]P29ece6a' # 2: Green
  printf %b '\e]P3e0af68' # 3: Yellow
  printf %b '\e]P47aa2f7' # 4: Blue
  printf %b '\e]P5bb9af7' # 5: Magenta
  printf %b '\e]P67dcfff' # 6: Cyan
  printf %b '\e]P7a9b1d6' # 7: White (Foreground)
  printf %b '\e]P8414868' # 8: Bright Black
  printf %b '\e]P9f14640' # 9: Bright Red
  printf %b '\e]PA9fe044' # A: Bright Green
  printf %b '\e]PBfaba4a' # B: Bright Yellow
  printf %b '\e]PC8db0ff' # C: Bright Blue
  printf %b '\e]PDc7a9ff' # D: Bright Magenta
  printf %b '\e]PEa4daff' # E: Bright Cyan
  printf %b '\e]PFc0caf5' # F: Bright White

  printf %b '\e]10;15'    # set foreground to slot 15
  printf %b '\e]11;0'     # set background to slot 0
  printf %b '\e[8]'       # lock colors

  clear
fi

if [ -x /usr/bin/dircolors ]; then
  eval "$(dircolors -b)"
  alias grep='grep --color=auto'
  alias diff='diff --color=auto'
  alias ip='ip --color=auto'
  alias nmcli='nmcli --colors=auto'
  export LESS_TERMCAP_mb=$'\E[1;31m'  # begin blink
  export LESS_TERMCAP_md=$'\E[1;36m'  # begin bold
  export LESS_TERMCAP_me=$'\E[0m'     # reset bold/blink
  export LESS_TERMCAP_so=$'\E[01;33m' # begin reverse video
  export LESS_TERMCAP_se=$'\E[0m'     # reset reverse video
  export LESS_TERMCAP_us=$'\E[1;32m'  # begin underline
  export LESS_TERMCAP_ue=$'\E[0m'     # reset underline
fi

alias make="make -j$(nproc)"
alias ninja="ninja -j$(nproc)"
alias ls='ls --color=auto --group-directories-first --sort=version'
alias le='eza --hyperlink=auto --group-directories-first --sort filename'
alias ll='eza -l --hyperlink=auto --group-directories-first --sort filename'
alias la='eza -Al --hyperlink=auto --group-directories-first --sort filename'
alias history="history 0"
alias gdb='gdb -q'
alias mx='tmux new -ADsmain'
alias tree='eza --tree'
alias rtup='gnirehtet run > /dev/null 2>&1 &'
alias rtdown='gnirehtet stop'
alias ff='fzf --preview="bat {}"'
alias ytda='yt-dlp --ignore-config --config-locations "$XDG_CONFIG_HOME/yt-dlp/audio.txt"'
alias ytdv='yt-dlp --ignore-config --config-locations "$XDG_CONFIG_HOME/yt-dlp/video.txt"'
alias noctalia-config='noctalia config export full > /tmp/cfg-x.toml && vi -d ~/.config/noctalia/config.toml /tmp/cfg-x.toml'
unalias run-help 2>/dev/null
autoload -Uz run-help
alias help='run-help'

source <(fzf --zsh)

eval $(lesspipe.sh)

fpath+="$ZDOTDIR/rust-completions"

# The following lines were added by compinstall
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' completer _expand _complete _match _ignored _prefix
zstyle ':completion:*' completions 1
zstyle ':completion:*' glob 1
zstyle ':completion:*' group-name ''
zstyle ':completion:*' list-prompt '%SAt %p: Hit TAB for more, or the character to insert%s'
zstyle ':completion:*' matcher-list '' 'm:{[:lower:]}={[:upper:]} m:{[:lower:][:upper:]}={[:upper:][:lower:]} r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' match-original both
zstyle ':completion:*' menu select=1
zstyle ':completion:*' rehash true
zstyle ':completion:*' select-prompt '%SScrolling active: current selection at %p%s'
zstyle ':completion:*' substitute 1
zstyle ':completion:*' verbose true
zstyle ':completion:*' preserve-prefix '//[^/]##/'
zstyle ':completion:*' expand prefix suffix
zstyle ':completion:*' file-sort name
zstyle ':completion:*' ignore-parents parent pwd directory
zstyle ':completion:*' insert-unambiguous true
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' list-dirs-first 1
zstyle ':completion:*:options' list-colors '=*=0;38;5;4'
zstyle :compinstall filename '/home/moon/.config/zsh/.zshrc'
autoload -Uz compinit
compinit -d "$ZDOTDIR/zcompdump"
# End of lines added by compinstall

eval "$(register-python-argcomplete pipx)"

autoload -Uz vcs_info
zstyle ':vcs_info:*' actionformats '%F{209}[%F{4}%b%F{46}|%F{196}%a%F{209}]%u%c%f '
zstyle ':vcs_info:*' formats '%F{209}[%F{4}%b%F{209}]%u%c%f '
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:*' unstagedstr '!'
zstyle ':vcs_info:*' stagedstr '+'
precmd_vcs_info() { vcs_info; }
precmd_functions+=(precmd_vcs_info)

if [ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
  . /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=244'
  ZSH_AUTOSUGGEST_STRATEGY=(history)
fi

########################################################################
################### Terminal  related  configuration ###################
########################################################################

function precmd {
  print -Pnr -- "$TERM_TITLE"
  # foot term integration
  print -Pn "\e]133;A\e\\"
  if ! builtin zle; then
    print -n "\e]133;D\e\\"
  fi
  if [ "$NEWLINE_BEFORE_PROMPT" = yes ]; then
    if [ -z "$_NEW_LINE_BEFORE_PROMPT" ]; then
      _NEW_LINE_BEFORE_PROMPT=1
    else
      print ""
    fi
  fi
}

function preexec {
  # foot term integration
  print -n "\e]133;C\e\\"
}

function osc7-pwd() {
  # foot term integration
  emulate -L zsh
  setopt extendedglob
  local LC_ALL=C
  printf '\e]7;file://%s%s\e\' $HOST ${PWD//(#m)([^@-Za-z&-;_~])/%${(l:2::0:)$(([##16]#MATCH))}}
}

function chpwd-osc7-pwd() {
  (( ZSH_SUBSHELL )) || osc7-pwd
}
add-zsh-hook -Uz chpwd chpwd-osc7-pwd

function cursor_mode() {
  cursor_block='\e[2 q'
  cursor_beam='\e[6 q'

  function zle-keymap-select {
    if [[ ${KEYMAP} == vicmd ]] || [[ $1 = 'block' ]]; then
      echo -ne $cursor_block
    elif [[ ${KEYMAP} == main ]] || [[ ${KEYMAP} == viins ]] || [[ ${KEYMAP} = '' ]] || [[ $1 = 'beam' ]]; then
      echo -ne $cursor_beam
    fi
  }

  zle-line-init() {
    echo -ne $cursor_beam
  }

  zle -N zle-keymap-select
  zle -N zle-line-init
}
cursor_mode

source "$ZDOTDIR/functions/create_projects"
source "$ZDOTDIR/functions/hotspot"
source "$ZDOTDIR/functions/backup"
source "$ZDOTDIR/functions/colors"

########################################################################
###################### FZF related  configuration ######################
########################################################################

function fuzzy_finder_parentdir() {
  get_parent_dirs() {
    local d=${PWD}
    until [[ "${d}" == "" ]]; do
      d=${d%/*}
      echo "${d:-/}"
    done
  }
  local DIR=$(get_parent_dirs | fzf)
  unfunction get_parent_dirs 2>/dev/null
  [[ -n $DIR ]] && cd "$DIR"
  zle reset-prompt
}
zle -N fuzzy_finder_parentdir
bindkey "^[x" fuzzy_finder_parentdir

function fuzzy_finder_dirstack() {
  print_stack() {
    local -a stack=("${dirstack[@]}")
    for d in "${stack[@]}"; do
      echo "$d"
    done
  }
  local DIR=$(print_stack | fzf)
  unfunction print_stack 2>/dev/null
  [[ -n $DIR ]] && cd "$DIR"
  zle reset-prompt
}
zle -N fuzzy_finder_dirstack
bindkey "^[s" fuzzy_finder_dirstack

########################################################################
##################### Prompt related configuration #####################
########################################################################

function configure_prompt() {
  case "$PROMPT_ALTERNATIVE" in
  twoline)
    PROMPT=$'%F{%(#.red.cyan)}┌──(%B%F{%(#.red.blue)}%n'@$'%m%b%F{%(#.red.cyan)})-[%B%F{reset}%(6~.%-1~/…/%4~.%5~)%b%F{%(#.red.cyan)}]\n└─%B%(#.%F{red}#.%F{blue}$)%b%F{reset} '
    RPROMPT=$'%(?.. %? %F{red}%B⨯%b%F{reset})%(1j. %j %F{cyan}%B⚙%b%F{reset}.) ${vcs_info_msg_0_}'
    ;;
  oneline)
    PROMPT=$'%B%F{%(#.red.blue)}%n'@$'%m%b%F{reset}:%B%F{%(#.red.cyan)}[%1/]${vcs_info_msg_0_}%b%F{reset}%(#.#.$) '
    RPROMPT=
    ;;
  esac
}

function toggle_oneline_prompt() {
  if [ "$PROMPT_ALTERNATIVE" = oneline ]; then
    PROMPT_ALTERNATIVE=twoline
  else
    PROMPT_ALTERNATIVE=oneline
  fi
  configure_prompt
  zle reset-prompt
}
zle -N toggle_oneline_prompt
bindkey "^P" toggle_oneline_prompt

case "$TERM" in
  linux | xterm-color | *-256color)
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
      color_prompt=yes
    else
      color_prompt=
    fi
  ;;
  *)
    color_prompt=
  ;;
esac

PROMPT_ALTERNATIVE=twoline
NEWLINE_BEFORE_PROMPT=yes
if [ "$color_prompt" = yes ]; then
  VIRTUAL_ENV_DISABLE_PROMPT=1
  configure_prompt
  if [[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
    . /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
    ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern regexp)
    ZSH_HIGHLIGHT_STYLES[default]=none
    ZSH_HIGHLIGHT_STYLES[unknown-token]=fg=red
    ZSH_HIGHLIGHT_STYLES[reserved-word]=fg=cyan,bold
    ZSH_HIGHLIGHT_STYLES[suffix-alias]=fg=green,bold
    ZSH_HIGHLIGHT_STYLES[global-alias]=fg=green,bold
    ZSH_HIGHLIGHT_STYLES[precommand]=fg=green
    ZSH_HIGHLIGHT_STYLES[commandseparator]=fg=blue,bold
    ZSH_HIGHLIGHT_STYLES[autodirectory]=fg=green
    ZSH_HIGHLIGHT_STYLES[path]=bold
    ZSH_HIGHLIGHT_STYLES[path_pathseparator]=
    ZSH_HIGHLIGHT_STYLES[path_prefix_pathseparator]=
    ZSH_HIGHLIGHT_STYLES[globbing]=fg=blue,bold
    ZSH_HIGHLIGHT_STYLES[history-expansion]=fg=blue,bold
    ZSH_HIGHLIGHT_STYLES[command-substitution]=none
    ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]=fg=magenta,bold
    ZSH_HIGHLIGHT_STYLES[process-substitution]=none
    ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]=fg=magenta,bold
    ZSH_HIGHLIGHT_STYLES[single-hyphen-option]=fg=green
    ZSH_HIGHLIGHT_STYLES[double-hyphen-option]=fg=green
    ZSH_HIGHLIGHT_STYLES[back-quoted-argument]=none
    ZSH_HIGHLIGHT_STYLES[back-quoted-argument-delimiter]=fg=blue,bold
    ZSH_HIGHLIGHT_STYLES[single-quoted-argument]=fg=yellow
    ZSH_HIGHLIGHT_STYLES[double-quoted-argument]=fg=yellow
    ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]=fg=yellow
    ZSH_HIGHLIGHT_STYLES[rc-quote]=fg=magenta
    ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]=fg=magenta,bold
    ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]=fg=magenta,bold
    ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]=fg=magenta,bold
    ZSH_HIGHLIGHT_STYLES[assign]=fg=green
    ZSH_HIGHLIGHT_STYLES[redirection]=fg=blue,bold
    ZSH_HIGHLIGHT_STYLES[named-fd]=none
    ZSH_HIGHLIGHT_STYLES[numeric-fd]=none
    ZSH_HIGHLIGHT_STYLES[arg0]=fg=cyan
    ZSH_HIGHLIGHT_STYLES[bracket-error]=fg=red,bold
    ZSH_HIGHLIGHT_STYLES[bracket-level-1]=fg=blue,bold
    ZSH_HIGHLIGHT_STYLES[bracket-level-2]=fg=green,bold
    ZSH_HIGHLIGHT_STYLES[bracket-level-3]=fg=magenta,bold
    ZSH_HIGHLIGHT_STYLES[bracket-level-4]=fg=yellow,bold
    ZSH_HIGHLIGHT_STYLES[bracket-level-5]=fg=cyan,bold
    ZSH_HIGHLIGHT_STYLES[cursor-matchingbracket]=fg=black,bg=white
  fi
fi
unset color_prompt

if [[ -z "${TMUX}" ]]; then
  fastfetch
fi

