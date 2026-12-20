#!/bin/bash

battery_percentage=$(cat /sys/class/power_supply/BAT0/capacity)
charging_status=$(cat /sys/class/power_supply/BAT0/status)

if [[ "$battery_percentage" -lt 10 && "$charging_status" == "Discharging" ]]; then 
  notify-send -u critical "Low Battery Power" --expire-time=8000
fi

