#!/usr/bin/env sh

choice=$(printf 'Toggle eDP\nMirror to HDMI\nLogout\nRestart\nShutdown' | dmenu -i )
[ -z "$choice" ] && exit 0

case "$choice" in
  "Toggle eDP")
    if xrandr --listmonitors | grep -q eDP-1; then
      xrandr --output eDP-1 --off
    else
      xrandr --output eDP-1 --auto --right-of HDMI-1
    fi
    ;;
  "Mirror to HDMI")
    xrandr --output HDMI-1 --auto --same-as eDP-1
    ;;
  Logout)   pkill -x dwm ;;
  Restart)  systemctl reboot ;;
  Shutdown) systemctl poweroff ;;
esac
