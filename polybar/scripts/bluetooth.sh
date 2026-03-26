#!/usr/bin/env bash

# Get powered state
power=$(bluetoothctl show | grep "Powered" | awk '{print $2}')

if [[ "$power" == "no" ]]; then
    echo " Off"
    exit
fi

# Get connected device
device=$(bluetoothctl info | grep "Name" | cut -d ' ' -f2-)

max_len=8
if [[ ${#device} -gt $max_len ]]; then
    device="${device:0:$max_len}..."
fi

if [[ -n "$device" ]]; then
    echo " $device"
else
    echo " On"
fi
