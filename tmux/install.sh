if [ ! -d ~/.config ]; then
  mkdir ~/.config
fi

if [ ! -e ~/.config/tmux ]; then
  ln -s $HOME/.dotfiles/tmux/config ~/.config/tmux
fi
