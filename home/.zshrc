# Powerlevel10k instant prompt should stay near the top.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"
export GOPATH="$HOME/go"
export EDITOR="hx"
export VISUAL="hx"
export PAGER="less"
export LESS="-R"

typeset -U path PATH
path=($GOPATH/bin $HOME/.opencode/bin $path)

[[ -o interactive ]] || return

ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

clear() {
  printf '\ec'
}

source "$ZSH/oh-my-zsh.sh"

alias air="$GOPATH/bin/air"
alias hack="zellij -l ~/.config/zellij/layouts/helix"
alias kill3000="lsof -t -i tcp:3000 | xargs kill -9"

alias clauded="claude --dangerously-skip-permissions"

claude-docker() {
  local PROJECT_DIR="${1:-$(pwd)}"
  local IMAGE_NAME="claude-sandbox"
  local INSTALL_DIR="$HOME/.claude-sandbox"

  if [[ "$(docker images -q $IMAGE_NAME 2>/dev/null)" == "" ]]; then
    echo "Building Claude sandbox image (first run only)..."
    docker build -q -t "$IMAGE_NAME" -f "$INSTALL_DIR/Dockerfile" "$INSTALL_DIR"
  fi

  docker run -it --rm \
    -v "$PROJECT_DIR:/home/claude/project" \
    -v "$HOME/.claude:/home/claude/.claude:ro" \
    -e "ANTHROPIC_API_KEY=${ANTHROPIC_API_KEY:-}" \
    "$IMAGE_NAME"
}

claude-init() {
  mkdir -p .claude
  cat > .claude/settings.json << 'SETTINGS'
{
  "permissions": {
    "allow": [
      "Bash(git status)", "Bash(git diff:*)", "Bash(git add:*)", "Bash(git commit:*)",
      "Bash(git log:*)", "Bash(git branch:*)", "Bash(npm:*)", "Bash(node:*)",
      "Bash(python:*)", "Bash(ls:*)", "Bash(mkdir:*)", "Bash(touch:*)",
      "Edit(**)", "Write(**)", "Read(**)"
    ],
    "ask": [
      "Bash(git push:*)", "Bash(aws:*)", "Bash(terraform:*)", "Bash(kubectl:*)",
      "Bash(docker push:*)", "Bash(sst:*)", "Bash(rm:*)"
    ],
    "deny": ["Bash(sudo:*)", "Read(.env)", "Read(.env.*)", "Read(secrets/**)"]
  }
}
SETTINGS
}

[[ -r "$HOME/.p10k.zsh" ]] && source "$HOME/.p10k.zsh"

case "$(uname -s)" in
  Darwin) dotfiles_os="macos" ;;
  Linux) dotfiles_os="linux" ;;
  *) dotfiles_os="$(uname -s | tr '[:upper:]' '[:lower:]')" ;;
esac
local_hook="$HOME/.config/dotfiles/os/$dotfiles_os/zshrc.local"
[[ -r "$local_hook" ]] && source "$local_hook"

unset dotfiles_os local_hook
