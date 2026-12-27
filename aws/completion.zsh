if [[ -f "$BREW_PATH/share/zsh/site-functions/_aws" ]]; then
	source "$BREW_PATH/share/zsh/site-functions/_aws" && compdef _aws aws
fi
