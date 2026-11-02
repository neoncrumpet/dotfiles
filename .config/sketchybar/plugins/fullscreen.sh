#!/bin/bash

# Hide the bar while the frontmost window is in macOS native fullscreen.
# Requires Accessibility/Automation permission for SketchyBar to query System Events.

SKETCHYBAR=${SKETCHYBAR_BIN:-/opt/homebrew/bin/sketchybar}

# The fullscreen space transition can fire space_change before AXFullScreen updates.
[[ $SENDER == space_change ]] && sleep 0.6

fullscreen=$(osascript -e 'tell application "System Events" to get value of attribute "AXFullScreen" of window 1 of (first process whose frontmost is true)' 2>/dev/null)

if [[ $fullscreen == true ]]; then
  $SKETCHYBAR --bar hidden=on
else
  $SKETCHYBAR --bar hidden=off
fi
