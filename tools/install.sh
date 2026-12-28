#!/usr/bin/env bash
#
# Set up the local environment (Ubuntu/Debian): Ruby via rbenv, Bundler and the site's gems.
# Safe to re-run.

set -euo pipefail

# Keep in sync with ruby-version in .github/workflows/pages-deploy.yml
RUBY_SERIES="3.3"

RBENV_DIR="$HOME/.rbenv"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

clone_or_update() {
  if [[ -d "$2/.git" ]]; then
    git -C "$2" pull --ff-only
  else
    git clone "$1" "$2"
  fi
}

# System packages needed to compile Ruby and native gems
sudo apt-get update
sudo apt-get install -y git curl build-essential libssl-dev libreadline-dev \
  zlib1g-dev libyaml-dev libffi-dev

clone_or_update https://github.com/rbenv/rbenv.git "$RBENV_DIR"
clone_or_update https://github.com/rbenv/ruby-build.git "$RBENV_DIR/plugins/ruby-build"

# Enable rbenv in future shells (added once)
if ! grep -qs 'rbenv init' "$HOME/.bashrc"; then
  {
    echo 'export PATH="$HOME/.rbenv/bin:$PATH"'
    echo 'eval "$(rbenv init - bash)"'
  } >>"$HOME/.bashrc"
fi

# Enable rbenv in this script
export PATH="$RBENV_DIR/shims:$RBENV_DIR/bin:$PATH"

# Latest patch release of the series
ruby_version="$(rbenv install --list-all | grep -E "^${RUBY_SERIES//./\\.}\.[0-9]+$" | sort -V | tail -n 1)"

rbenv install --skip-existing "$ruby_version"
rbenv global "$ruby_version"

gem install bundler --conservative
rbenv rehash

cd "$REPO_DIR"
bundle install

echo -e "\n> Done. Open a new terminal, then start the site with: ./tools/run.sh"
