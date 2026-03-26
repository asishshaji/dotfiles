#!/bin/bash
# Lock the screen
betterlockscreen -l

# Give a small delay to ensure lock is applied
sleep 2

# Suspend, then hibernate
systemctl suspend-then-hibernate
