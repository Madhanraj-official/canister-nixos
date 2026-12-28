#!/usr/bin/env bash

CARD="/sys/class/drm/card0/device"

# GPU utilization (%)
util=$(cat $CARD/gpu_busy_percent 2>/dev/null || echo "N/A")

# Temperature (millidegree → degree)
temp_raw=$(cat $CARD/hwmon/hwmon*/temp1_input 2>/dev/null)
temp=$((temp_raw / 1000))

# Memory (iGPU uses shared memory → GTT)
mem_used=$(cat $CARD/mem_info_gtt_used 2>/dev/null)
mem_total=$(cat $CARD/mem_info_gtt_total 2>/dev/null)

# Convert bytes → MiB
mem_used=$((mem_used / 1024 / 1024))
mem_total=$((mem_total / 1024 / 1024))

# GPU name
gpu_name=$(cat $CARD/uevent | grep "^DRIVER=" | cut -d= -f2)
chip=$(cat $CARD/device 2>/dev/null)

echo "{\"text\": \"󰓹 ${util}%\", \"tooltip\": \"GPU: AMD Integrated \nUsage: ${util}%\nTemperature: ${temp}°C\nMemory (Shared): ${mem_used}MiB / ${mem_total}MiB\"}"
