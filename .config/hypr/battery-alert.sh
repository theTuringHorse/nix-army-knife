#!/bin/sh
# Low-battery warnings, shown by mako (styled in ~/.config/mako/config).
# Warns once each at 30%, 10% and 3% while discharging; resets when charging.
# 3% is the "last minute" warning: UPower powers off/hibernates at 2%.

BAT=$(ls -d /sys/class/power_supply/BAT* 2>/dev/null | head -n1)
[ -n "$BAT" ] || exit 0
ICONS="${XDG_CONFIG_HOME:-$HOME/.config}/mako/icons"

notify() { # $1 = urgency, $2 = icon, $3 = title, $4 = body
	# The sync hint makes each alert replace the previous one instead of stacking.
	notify-send -a battery -u "$1" -i "$ICONS/$2.svg" \
		-h string:x-canonical-private-synchronous:battery "$3" "$4"
}

warned=100
while :; do
	cap=$(cat "$BAT/capacity")
	status=$(cat "$BAT/status")

	if [ "$status" = "Discharging" ]; then
		if [ "$cap" -le 3 ] && [ "$warned" -gt 3 ]; then
			notify critical battery-empty "Battery at ${cap}%" "Shutting down any moment. Plug in now."
			warned=3
		elif [ "$cap" -le 10 ] && [ "$warned" -gt 10 ]; then
			notify critical battery-critical "Battery critical: ${cap}%" "Plug in soon."
			warned=10
		elif [ "$cap" -le 30 ] && [ "$warned" -gt 30 ]; then
			notify normal battery-low "Battery low: ${cap}%" "Consider plugging in."
			warned=30
		fi
	else
		warned=100
	fi

	sleep 30
done
