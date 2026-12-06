# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export MANPAGER='nvim +Man!'
export ZSH="$HOME/.oh-my-zsh"
export PATH=$PATH:~/.local/bin
export PATH=$PATH:/Users/philipportner/.local/bin
export PATH=$PATH:/usr/local/go/bin
export PATH=$PATH:~/go/bin
alias ctags='/usr/local/bin/ctags'

alias y='yazi'

ZSH_THEME="powerlevel10k/powerlevel10k"

COLORTERM="truecolor"
DISABLE_UNTRACKED_FILES_DIRTY="true"

plugins=(
  autojump
  git
  sudo
  zsh-syntax-highlighting
  vi-mode
  zsh-autosuggestions
  docker
  docker-compose
)

# Keep one completion cache, so a changing hostname doesn't create new .zcompdump-* files
export ZSH_COMPDUMP="$HOME/.cache/zsh/zcompdump-$ZSH_VERSION"

source $ZSH/oh-my-zsh.sh

export EDITOR=/opt/homebrew/bin/nvim
# export JAVA_HOME='/usr/lib/jvm/java-8-openjdk-amd64/'

alias nv="nvim"
alias grh="git reset --hard"
alias gg="git grep -iG"
alias gstns="git status --ignore-submodules"
alias gl="git log --oneline"
alias gc="git add . && git commit -m '.' && git push"
alias ls='eza'
alias tm="tmux"
alias t1='eza -T -L 1 -a'
alias t2='eza -T -L 2 -a'
alias t3='eza -T -L 3 -a'
alias 001='ssh so001'
alias 005='ssh so005'
alias 008='ssh so008'
alias 012='ssh so012'
alias su2='ssh su2'
alias cpu='cpufetch --color 166,0,0:0,0,0:0,0,0:0,94,139:0,0,0'
alias jjst='jj st --no-pager'
alias jjd='jj diff'
alias jjf='jj fix'
alias jjl='jj --no-pager'
alias jjsi='jj split -i'

obj () {
    objdump -rw -C -d $@ | nvim -
}
# perf stat -e cycles,branches,branch-misses,L1-icache-loads,L1-icache-loads-misses,iTLB-loads,iTLB-loads-misses -r 3 ./a.out

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
# export FZF_DEFAULT_COMMAND='rg --files --no-ignore --hidden --follow --glob "!.git/**"'

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
#export SYSTEMDS_ROOT=/home/phil/Documents/systemds
#export PATH=$SYSTEMDS_ROOT/bin:$PATH
#export NNN_PLUG='f:fzopen;p:mocplay;d:diffs;t:nmount;v:feh;j:autojump'
export BAT_THEME="modus_operandi"
#export NVM_DIR="$HOME/.nvm"
export FZF_DEFAULT_OPTS=$FZF_DEFAULT_OPTS'
    --color=fg:#4d4d4c,bg:#ffffff,hl:#d7005f
    --color=fg+:#4d4d4c,bg+:#e8e8e8,hl+:#d7005f
    --color=info:#4271ae,prompt:#8959a8,pointer:#d7005f
    --color=marker:#4271ae,spinner:#4271ae,header:#4271ae'
# export FZF_DEFAULT_OPTS='--color=bg+:#3c3836,bg:#282828,spinner:#fb4934,hl:#928374,fg:#ebdbb2,header:#928374,info:#8ec07c,pointer:#fb4934,marker:#fb4934,fg+:#ebdbb2,prompt:#fb4934,hl+:#fb4934'
#source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
#export PATH="/opt/homebrew/opt/llvm/bin:$PATH"
#export CC="/opt/homebrew/opt/llvm/bin/clang"
#export CXX="$CC++"
#export LDFLAGS="$LDFLAGS -L/opt/homebrew/opt/llvm/lib"
#export CPPFLAGS="$CPPFLAGS -I/opt/homebrew/opt/llvm/include"

export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:/opt/homebrew/Cellar/libevent/2.1.12_1/lib/"
export MODULAR_HOME="/Users/philipportner/.modular"
export PATH="/Users/philipportner/.modular/pkg/packages.modular.com_mojo/bin:$PATH"

# bun completions
[ -s "/Users/philipportner/.bun/_bun" ] && source "/Users/philipportner/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

llvm21() {
  local p="$(brew --prefix llvm@21)/bin"
  export PATH="$p:$PATH"
  export CC="$p/clang"
  export CXX="$p/clang++"
}

tmux-dev() {
  local base="${1:-dev}"
  local s_nvim="${base}-nvim" s_term="${base}-term"

  if [[ -n "$TMUX" ]]; then
    print -u2 "dev: don't run this from inside tmux"
    return 1
  fi

  if ! tmux has-session -t "=${base}" 2>/dev/null; then
    tmux new-session -d -s "${base}" -n nvim
    tmux new-window -d -t "${base}:" -n terminal
  fi

  tmux has-session -t "=${s_nvim}" 2>/dev/null || tmux new-session -d -t "${base}" -s "${s_nvim}"
  tmux has-session -t "=${s_term}" 2>/dev/null || tmux new-session -d -t "${base}" -s "${s_term}"

  tmux select-window -t "${s_nvim}:nvim"
  tmux select-window -t "${s_term}:terminal"

  osascript - "$s_nvim" "$s_term" <<'APPLESCRIPT'
on run argv
  set nvimSession to item 1 of argv
  set termSession to item 2 of argv
  set nvimCmd to "/bin/zsh -lc 'tmux attach -t " & nvimSession & "; tmux kill-session -t " & nvimSession & " 2>/dev/null'"
  set termCmd to "/bin/zsh -lc 'tmux attach -t " & termSession & "; tmux kill-session -t " & termSession & " 2>/dev/null'"
  tell application "iTerm"
    create window with default profile command nvimCmd
    create window with default profile command termCmd
    activate
  end tell
end run
APPLESCRIPT
}

# opencode
export PATH=/Users/philipportner/.opencode/bin:$PATH
