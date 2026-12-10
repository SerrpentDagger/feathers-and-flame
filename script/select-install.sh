# This file contains code originally written as part of Omarchy,
# before being modified for use in Feathers and Flame.
# The original code is made available under the following license.
#
#######################################################################
#
# Copyright (c) David Heinemeier Hansson
#
# Permission is hereby granted, free of charge, to any person obtaining
# a copy of this software and associated documentation files (the
# "Software"), to deal in the Software without restriction, including
# without limitation the rights to use, copy, modify, merge, publish,
# distribute, sublicense, and/or sell copies of the Software, and to
# permit persons to whom the Software is furnished to do so, subject to
# the following conditions:
#
# The above copyright notice and this permission notice shall be
# included in all copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
# EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
# MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND
# NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE
# LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION
# OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION
# WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
#
#######################################################################

if [[ $# -lt 2 ]]; then
	echo "Must specify selection file and kind of thing!"
	exit 1
fi

source "$HOME/.local/share/feathers-and-flame/vars.sh"

package_info='pacman -Sii {1} || echo "Failed to get info for {1}"'
fzf_args=(
	--multi
	--header="Select which $2 packages to install."
	--preview "$package_info"
	--preview-label='alt-p: toggle description, alt-j/k: scroll, tab: multi-select, escape: none of them'
	--preview-label-pos='bottom'
	--preview-window 'down:65%:wrap'
	--bind 'alt-p:toggle-preview'
	--bind 'alt-d:preview-half-page-down,alt-u:preview-half-page-up'
	--bind 'alt-k:preview-up,alt-j:preview-down'
	--color 'pointer:green,marker:green'
)

echo "$FEATHERP/$1"
pkg_names=$(grep -v '^#' "$FEATHERP/$1" | grep -v '^$' | fzf "${fzf_args[@]}" || true)
for package in "${pkg_names[@]}"; do
	echo "$package" >>"$FEATHERP/user-selected.packages"
done
