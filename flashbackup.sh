#!/usr/bin/env bash

set -Eeuo pipefail

###############################################################################
# Configuration

# Label of the backup USB drive.
USB_LABEL="Daroch"

###############################################################################
# Find the USB mount point
###############################################################################

USB_MOUNT=$(findmnt -rn -S LABEL="$USB_LABEL" -o TARGET || true)

if [[ -z "$USB_MOUNT" ]]; then
	echo "Backup drive \"$USB_LABEL\" is not mounted."
	exit 1
fi

###############################################################################
# Backup function
#
# Arguments:
#   $1 -> Source directory
#   $2 -> Destination directory
###############################################################################

backup() {
	local src="$1"
	local dst="$2"

	# Create destination directory if it doesn't exist.
	mkdir -p "$dst"

	# Synchronize files.
	# Only changed files are copied.
	# Deleted files are also removed from the backup.
	rsync \
		-aHAX \
		--delete \
		--out-format="%n" \
		"$src/" \
		"$dst/"
}

###############################################################################
# Backup categories
#
# Key   -> Folder created on the USB drive.
# Value -> One or more directories to back up.
###############################################################################

declare -A BACKUPS=(
	["config"]="
		$HOME/.config/nvim
		$HOME/.config/hypr
		$HOME/.config/waybar
		$HOME/.config/kitty
		$HOME/.config/yazi
		$HOME/.config/lazygit
		$HOME/.config/ohmyposh
		$HOME/.config/rofi
		$HOME/.config/tmux
		$HOME/.config/wlogout
		$HOME/.config/dunst
	"

	["documents"]="
		$HOME/Documents
	"

	["downloads"]="
		$HOME/Downloads
	"

	["pictures"]="
		$HOME/Pictures
	"

	["music"]="
		$HOME/Music
	"

	["videos"]="
		$HOME/Videos
	"
)

###############################################################################
# Start backup
###############################################################################

for category in "${!BACKUPS[@]}"; do
	# Create category directory on the USB.
	DEST="$USB_MOUNT/$category"
	mkdir -p "$DEST"

	# Backup every directory in the current category.
	while read -r src; do
		[[ -z "$src" ]] && continue
		backup "$src" "$DEST/$(basename "$src")"
	done <<<"${BACKUPS[$category]}"
done

###############################################################################

echo "Backup completed."
