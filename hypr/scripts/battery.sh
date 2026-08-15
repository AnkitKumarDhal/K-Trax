#!/usr/bin/env bash

for battery in /sys/class/power_supply/BAT*/capacity; do
    if [[ -f "$battery" ]]; then
        printf 'BAT: %s%%\n' "$(cat "$battery")"
        exit 0
    fi
done

printf 'BAT: --\n'
