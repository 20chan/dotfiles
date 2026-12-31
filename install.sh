#!/bin/bash

set -ex

DOTFILES_PATH="${HOME}/.dotfiles"

ZSHRC_PATH="${HOME}/.zshrc"
ZSHRC_D_PATH="${HOME}/.zshrc.d"
VIMRC_PATH="${HOME}/.vimrc"
TMUX_CONF_PATH="${HOME}/.tmux.conf"

install_fzf() {
  [ -d ~/.fzf ] && return
  git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
  ~/.fzf/install
}

install_tmux_plugins() {
  [ -d ~/.tmux/plugins/tpm ] && return
  git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
}

install_vimplug() {
  [ -f ~/.vim/autoload/plug.vim ] && return
  curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
}

install_pure() {
  [ -d ~/.zsh/pure ] && return
  git clone https://github.com/sindresorhus/pure ~/.zsh/pure
}

install() {
  install_fzf
  install_vimplug
  install_tmux_plugins
  install_pure
}

backup_file() {
  [[ -f "${1}" || -h "${1}" ]] && mv "$1" "${1}.backup"
  return 0
}

link() {
  backup_file "${ZSHRC_PATH}"
  backup_file "${VIMRC_PATH}"
  backup_file "${TMUX_CONF_PATH}"

  ln -s "${DOTFILES_PATH}/zshrc" "${ZSHRC_PATH}"
  ln -s "${DOTFILES_PATH}/zshrc.d" "${ZSHRC_D_PATH}"
  ln -s "${DOTFILES_PATH}/vimrc" "${VIMRC_PATH}"
  ln -s "${DOTFILES_PATH}/tmux.conf" "${TMUX_CONF_PATH}"
}

config() {
  git config --global user.name 20chan
  git config --global user.email 2@0chan.dev
  git config --global push.default current
}

until [ "$#" == 0 ]; do
  time $1
  shift
done
