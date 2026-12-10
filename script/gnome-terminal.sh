#!/bin/bash

gum style --bold --foreground="#DDDD44" "Install and setup alacritty terminal in nautilus context menu..."
source "$HOME/.local/share/feathers-and-flame/vars.sh"

repo_url="https://github.com/SerrpentDagger/nautilus-open-any-terminal"
wd_name="gnome-terminal"

# Download repo into tmp
source "$FEATHERH/tmp-spawn.sh"
git clone "$repo_url" "$FEATHERT/$wd_name" >/dev/null
cd "$FEATHERT" || exit 1
if ! [[ -d "./$wd_name" ]]; then
	echo "Failed to clone $wd_name! Exiting."
	exit 1
fi
cd "$wd_name" || exit 1

make
sudo make install-nautilus schema

nautilus -q || true
sudo glib-compile-schemas /usr/share/glib-2.0/schemas || echo "Warning: Failed to compile glib schemas!"
if gsettings set com.github.stunkymonkey.nautilus-open-any-terminal terminal alacritty; then
	source "$FEATHERH/sel-comps.sh" --pending remove "Alacritty in Nautilus"
else
	echo "Warning: Failed to set Nautilus terminal to Alacritty!"
fi

# Remove temp download
source "$FEATHERH/tmp-clear.sh"
