
export HOME_LOCAL="$HOME/.local"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME_LOCAL/share"
export XDG_STATE_HOME="$HOME_LOCAL/state"
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"

export WORDCHARS=${WORDCHARS//\//}
export KEYTIMEOUT=1
export PROMPT_EOL_MARK=""
export TIMEFMT=$'\nreal\t%E\t%J\nuser\t%U\nsys\t%S\ncpu\t%P'
export HISTFILE="$ZDOTDIR/zsh_history"
export HISTSIZE=100000
export SAVEHIST=100000
export HISTORY_IGNORE="(cd *|builtin *|bg *|fg *|fc *|cp *|la *|ls *|ll *|* --help|* --version|ytd[av] *)"

export NVIM_APPNAME=nvim
export EDITOR=nvim
export SUDO_EDITOR="$EDITOR"
export VISUAL="$EDITOR"
export PSQL_EDITOR="$EDITOR"
export PAGER=/usr/bin/less
export MANPAGER='nvim +Man!'

export PGHOST=localhost
export PGHOSTADDR=127.0.0.1
export PGPORT=5432
export PGDATABASE=postgres
export PGUSER=postgres
export PSQLRC="$XDG_CONFIG_HOME/psql/psqlrc"
export PSQL_HISTORY="$XDG_CONFIG_HOME/psql/psql_history"
export PG_COLOR=always

export GOPATH="$XDG_DATA_HOME/go"
export PYTHON_HISTORY="$XDG_CACHE_HOME/pip/.python_history"
export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npmrc"
export RUSTUP_HOME="$XDG_DATA_HOME/rustup"
export CARGO_HOME="$XDG_DATA_HOME/cargo"

export RIPGREP_CONFIG_PATH="$XDG_CONFIG_HOME/ripgrep/ripgrep.conf"
export FZF_DEFAULT_COMMAND='rg --files --color=never'
export FZF_COMPLETION_TRIGGER='//'
export FZF_DEFAULT_OPTS_FILE="$XDG_CONFIG_HOME/fzf/.fzfrc"
export FZF_CTRL_T_OPTS='--preview="(2> /dev/null bat {} || eza --tree --colour always {})"'
export FZF_ALT_C_OPTS='--preview "eza --tree --colour always {}"'

export JAVA_HOME="/usr/lib/jvm/java-21-openjdk"
export ANDROID_HOME="$HOME/Android/Sdk"
# export QT_QPA_PLATFORM=xcb

typeset -U path PATH
path=( "$HOME_LOCAL/bin" $path )
path=( $ANDROID_HOME/cmdline-tools/latest/bin $ANDROID_HOME/platform-tools $ANDROID_HOME/emulator $path )
