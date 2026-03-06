#!/usr/bin/env bash
# Center a yabai window on its display
WIN_ID=$1
win_info=$(yabai -m query --windows --window $WIN_ID)
display_info=$(yabai -m query --displays --window $WIN_ID)
win_w=$(echo "$win_info" | jq -r '.frame.w')
win_h=$(echo "$win_info" | jq -r '.frame.h')
disp_w=$(echo "$display_info" | jq -r '.frame.w')
disp_h=$(echo "$display_info" | jq -r '.frame.h')
disp_x=$(echo "$display_info" | jq -r '.frame.x')
disp_y=$(echo "$display_info" | jq -r '.frame.y')
new_x=$(echo "$disp_x + ($disp_w - $win_w) / 2" | bc)
new_y=$(echo "$disp_y + ($disp_h - $win_h) / 2" | bc)
yabai -m window $WIN_ID --move abs:$new_x:$new_y
