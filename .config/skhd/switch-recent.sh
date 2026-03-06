#!/bin/bash
# Get recent window info
info=$(yabai -m query --windows --window recent)
app=$(echo "$info" | jq -r '.app')
winid=$(echo "$info" | jq -r '.id')

# Activate the app (this switches to its space automatically)
open -a "$app"

# Small delay then focus the specific window
sleep 0.1
yabai -m window --focus "$winid"
