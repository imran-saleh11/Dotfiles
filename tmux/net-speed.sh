#!/usr/bin/env bash

# Detect active interface (Arch-safe)
IFACE=$(ip route | awk '/default/ {print $5; exit}')

# Bail if no interface
[ -z "$IFACE" ] && tmux set -g @net_speed "" && exit 0

read RX1 TX1 < <(
  awk -v iface="$IFACE" '$1 ~ iface":" {print $2, $10}' /proc/net/dev
)

sleep 1

read RX2 TX2 < <(
  awk -v iface="$IFACE" '$1 ~ iface":" {print $2, $10}' /proc/net/dev
)

DOWN=$(( (RX2 - RX1) / 1024 ))
UP=$(( (TX2 - TX1) / 1024 ))

# Pretty units
fmt() {
  if [ "$1" -ge 1024 ]; then
    printf "%.1fM" "$(awk "BEGIN {print $1/1024}")"
  else
    printf "%dK" "$1"
  fi
}

DOWN_C=$(tmux show -gv @net_down_color)
UP_C=$(tmux show -gv @net_up_color)
WIFI_C=$(tmux show -gv @net_wifi_color)
NUM_C=$(tmux show -gv @net_num_color)

tmux set -g @net_speed \
"#[fg=$WIFI_C]  \
#[fg=$NUM_C]$(fmt "$DOWN") #[fg=$DOWN_C]⇣ \
#[fg=$NUM_C]$(fmt "$UP") #[fg=$UP_C]⇡"

