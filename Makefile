# find Homebrew right after it is installed, before a new shell is opened
export PATH := /opt/homebrew/bin:/usr/local/bin:$(PATH)

DOTFILES = $(shell find -H $(CURDIR) -maxdepth 2 -name '*.symlink' -not -path "*.git*")

all: dotfiles install

.PHONY: dotfiles
dotfiles:
	@echo "installing dotfiles"
	$(foreach src,$(DOTFILES),$(shell ln -sfn $(src) $(HOME)/.$(shell basename $(subst .symlink,,$(src)))))

.PHONY: install
install:
	./brew/install.sh
	@echo "› brew bundle"
	-brew bundle
	@echo "› zsh completions"
	-./bin/regen-completions
	@echo "› running installers"
	@rc=0; for f in $$(find . -name install.sh -not -path './brew/*' | sort); do \
		echo "› $$f"; \
		$$f || { echo "FAILED: $$f"; rc=1; }; \
	done; exit $$rc
