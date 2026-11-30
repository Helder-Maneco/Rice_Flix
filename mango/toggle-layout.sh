#!/usr/bin/env bash
CONFIG="$HOME/.config/mango/config.conf"
STATE="$HOME/.config/mango/.layout-state"

if [[ ! -f "$STATE" ]]; then
    echo "scroller" > "$STATE"
fi

CURRENT=$(cat "$STATE")

if [[ "$CURRENT" == "scroller" ]]; then
    NEXT="dwindle"
else
    NEXT="scroller"
fi

sed -i "s/^circle_layout=.*/circle_layout=scroller,dwindle/" "$CONFIG"

echo "$NEXT" > "$STATE"

# Alternar entre Scroller e Dwindle
exec mmsg dispatch switch_layout
