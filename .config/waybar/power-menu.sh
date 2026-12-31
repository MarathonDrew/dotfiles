#!/usr/bin/env bash
# ~/.config/waybar/power-menu.sh
# Simple wofi power menu for Hyprland.

options="Lock
Logout
Suspend
Reboot
Shutdown"

chosen=$(printf '%s\n' "$options" | wofi --dmenu --prompt "Power" --width 250 --height 260)

case "$chosen" in
    Lock)     hyprlock ;;
    Logout)   hyprctl dispatch 'hl.dsp.exit()' ;;
    Suspend)  systemctl suspend ;;
    Reboot)   systemctl reboot ;;
    Shutdown) systemctl poweroff ;;
esac
