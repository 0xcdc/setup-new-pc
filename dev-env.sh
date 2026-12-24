#!/usr/bin/env bash
set -euo pipefail

SESSION="foodbank"
UI_DIR="$HOME/github/rfb2-client-app"
NODE_DIR="$HOME/github/rfb2-server"

# If the session already exists, just attach to it
if tmux has-session -t "$SESSION" 2>/dev/null; then
  exec tmux attach -t "$SESSION"
fi

# Window 0: vite
tmux new-session -d -s "$SESSION" -n "vite" -c "$UI_DIR"
tmux send-keys -t "$SESSION:vite" "npm run start" C-m

# Window 1: node
tmux new-window -t "$SESSION" -n "node" -c "$NODE_DIR"
tmux send-keys -t "$SESSION:node" "npm run debug-start" C-m

# Window 2: cmd (idle shell ready for ad-hoc commands)
tmux new-window -t "$SESSION" -n "cmd" -c "$NODE_DIR"

# Window 3: vim
tmux new-window -t "$SESSION" -n "vim" -c "$NODE_DIR"
tmux send-keys -t "$SESSION:vim" "vim ." C-m

# Focus the first window and attach
tmux select-window -t "$SESSION:cmd"
exec tmux attach -t "$SESSION"
