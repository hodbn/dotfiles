# Dotfiles

My private dotfiles collection, used as a reference for me and others.  

**To install the dotfiles**

```
git clone https://github.com/hodbn/dotfiles ~/.dotfiles
cd ~/.dotfiles && make
```

**Secrets**

Tokens live in the macOS Keychain, not in shell startup files. `zsh/secrets.zsh`
passes them only to the commands that need them.

```
secret set FONTAWESOME_NPM_AUTH_TOKEN   # hidden prompt
secret set GRAFANA_CLOUD_API_KEY
buf registry login                      # BUF_TOKEN is read from ~/.netrc
secret run NAME -- some-command         # one-off use
```
