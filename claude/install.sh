# Link only the files kept in this repo. The rest of ~/.claude holds private
# state such as history and sessions, and must stay out of git.
mkdir -p ~/.claude/commands

for f in settings.json statusline-command.sh commands/rebase.md
do
	if [ ! -e ~/.claude/$f ]
	then
		ln -s $HOME/.dotfiles/claude/$f ~/.claude/$f
	fi
done
