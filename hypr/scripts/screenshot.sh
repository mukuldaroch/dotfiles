#!/bin/bash

# Screenshot directory
SCREENSHOT_DIR="$HOME/Pictures/screenshots"

# Screenshot filename
NAME="screenshot_$(date +%d%m%Y_%H%M%S).jpg"
SCREENSHOT_PATH="$SCREENSHOT_DIR/$NAME"

# Ensure screenshot directory exists
mkdir -p "$SCREENSHOT_DIR"

# Take full screen screenshot
if grimblast save output "$SCREENSHOT_PATH"; then

	# Copy image to Wayland clipboard
	if wl-copy --type image/jpeg <"$SCREENSHOT_PATH"; then
		notify-send "Screenshot Taken" \
			"Saved and copied to clipboard: $NAME"
	else
		notify-send "Screenshot Taken" \
			"Saved, but failed to copy to clipboard."
	fi

else
	notify-send "Screenshot Failed" \
		"Unable to capture screenshot."
	exit 1
fi
