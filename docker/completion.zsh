# _docker is autoloaded from this folder via fpath
if (( $+commands[docker] )); then
	compdef _docker docker
fi
