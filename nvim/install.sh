if [ ! -d ~/.config ]
then
  mkdir ~/.config
fi

if [ ! -e ~/.config/nvim ]
then
	ln -s $HOME/.dotfiles/nvim/config ~/.config/nvim

	# The first launch installs the newest plugins and rewrites the lockfile,
	# so put the lockfile back and restore the pinned versions.
	if which nvim > /dev/null 2>&1
	then
		lock=$HOME/.dotfiles/nvim/config/lazy-lock.json
		saved=$(mktemp)
		cp "$lock" "$saved"
		nvim --headless +qa
		cp "$saved" "$lock"
		nvim --headless "+Lazy! restore" +qa
		cp "$saved" "$lock"
		rm -f "$saved"
	fi
fi
