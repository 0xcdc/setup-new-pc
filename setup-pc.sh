#!/usr/bin/bash
source setup-pc-lib.sh

apt_install curl git mysql-server tmux vim vim-gtk3 vim-gui-common xclip
appendFileIfNotExists 'set -o vi' "$HOME/.bashrc"
setupGit
setupVim
setupNvm
setupDevEnv

export NVM_DIR=$HOME/.nvm;
source $NVM_DIR/nvm.sh;

nvm install --lts
appendFileIfNotExists 'nvm use --lts' "$HOME/.bashrc"

github_project rfb2-server rfb2-client-app setup-new-pc

echo '
source $HOME/.bashrc
' | xclip -sel clip
echo please paste and run the buffer to reload bashrc
