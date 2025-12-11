#!/bin/bash
pgrep swww-daemon > /dev/null || swww-daemon &
WALL_DIR="/home/adelaide/wallpapers"
DELAY=30  # seconds between changes

while true; do
for img in "$WALL_DIR"/*.{png,jpg,jpeg,gif}; do   
    swww img "$img" --transition-type any --transition-duration 1
    sleep $DELAY
  done
done
