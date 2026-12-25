#!/usr/bin/env bash
# Set up a new Apple Silicon Mac. Stops at the first failure.
set -euo pipefail

softwareupdate -ia
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
# The installer doesn't change the current shell's PATH.
eval "$(/opt/homebrew/bin/brew shellenv)"
brew doctor || true # exits non-zero for mere warnings

cd ~
git init .
git remote add -t \* -f origin https://github.com/kylekoza/dotfiles
git checkout master
git branch --set-upstream-to=origin/master master
git pull origin master
git remote set-url origin git@github.com:kylekoza/dotfiles.git

# These two update themselves, so they are plain clones rather than submodules.
git clone https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh
git clone https://github.com/VundleVim/Vundle.vim.git ~/.vim/bundle/Vundle.vim

# Custom oh-my-zsh plugins (zsh-autosuggestions, zsh-syntax-highlighting)
git submodule update --init .oh-my-zsh-custom/plugins/zsh-autosuggestions .oh-my-zsh-custom/plugins/zsh-syntax-highlighting

brew install mas
mas install 497799835 # Install Xcode
sudo /Applications/Xcode.app/Contents/Developer/usr/bin/xcodebuild -license accept
for pkg in /Applications/Xcode.app/Contents/Resources/Packages/*.pkg; do sudo installer -pkg "$pkg" -target /; done
sudo xcode-select -s /Applications/Xcode.app/Contents/Developer

export HOMEBREW_NO_ANALYTICS=1

brew bundle install --file="$HOME/Brewfile"

vim +PluginInstall +qall
cd ~/.vim/bundle/youcompleteme
python3 install.py
cd ~

# Python tooling is handled by uv (installed via the Brewfile). Examples:
#   uv tool install ruff                   # global CLIs, installed to ~/.local/bin
#   uv venv && source .venv/bin/activate   # per-project virtualenv
#   uv pip install -r requirements.txt     # into the active venv (no PEP 668 wall)
