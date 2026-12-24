#!/usr/bin/env bash

STATE_FILE="/tmp/READING_MODE_ENABLED"

pkill -f wl-gammactl-rust
while pgrep -f wl-gammactl-rust; do
	sleep 0.05    # Can't risk running two gammactl instances
done

if [ -f "$STATE_FILE" ]; then
	# File existed:         Turn OFF Reading Mode
	rm -f "$STATE_FILE"
	wl-gammactl-rust -c 0.85 -g 0.75 -s 1.14 -t 6500 &
	# wl-gammactl-rust -c 0.90 -g 0.90 -s 1.14 -t 6500 &
	# wl-gammactl-rust -c 0.70 -g 0.85 -s 1.14 -t 6500 &

else
	# File didn't exist:    Turn ON Reading Mode
	touch "$STATE_FILE"
	wl-gammactl-rust -c 0.95 -g 0.85 -s 1.14 -t 4000 &
	# wl-gammactl-rust -c 1.00 -g 0.90 -s 1.14 -t 4000 &
fi

pkill -RTMIN+8 waybar    # Update waybar


