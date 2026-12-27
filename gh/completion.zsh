if [[ -f "$BREW_PATH/share/zsh/site-functions/_gh" ]]; then
	source "$BREW_PATH/share/zsh/site-functions/_gh" && compdef _gh gh
fi
