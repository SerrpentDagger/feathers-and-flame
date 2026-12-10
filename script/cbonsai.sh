#!/bin/bash

gum style --bold --foreground="#DDDD44" "Installing Bonsai Screensaver..."
source "$HOME/.local/share/feathers-and-flame/vars.sh"

repo_url="https://github.com/SerrpentDagger/ff-cbonsai"
wd_name="cbonsai"

# Download repo into tmp
source "$FEATHERH/tmp-spawn.sh"
git clone "$repo_url" "$FEATHERT/$wd_name" >/dev/null
cd "$FEATHERT" || exit 1
if ! [[ -d "./$wd_name" ]]; then
	echo "Failed to clone $wd_name! Exiting."
	exit 1
fi
cd "$wd_name" || exit 1

sudo make install

# Remove temp download
source "$FEATHERH/tmp-clear.sh"

source "$FEATHERH/sel-comps.sh" --pending remove "Bonsai Screensaver"
