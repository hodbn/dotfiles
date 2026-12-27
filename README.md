# Dotfiles

My private dotfiles collection, used as a reference for me and others.  

**To install the dotfiles**

```
git clone https://github.com/hodbn/dotfiles ~/.dotfiles
cd ~/.dotfiles && make
```

**Secrets**

Tokens live in the macOS Keychain. [direnv](https://direnv.net) loads them only
inside the folders that need them, from an `.envrc` such as `~/tannin/.envrc`:

```
export NAME="$(security find-generic-password -s env:NAME -w)"
```

Store the value (hidden prompt), then approve the file:

```
security add-generic-password -U -a "$USER" -s env:NAME -w
direnv allow ~/tannin
```
