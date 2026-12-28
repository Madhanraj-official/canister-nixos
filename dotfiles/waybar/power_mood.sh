#!/usr/bin/env bash

GPU_MODE=$(cat /sys/class/drm/card1/device/power_dpm_force_performance_level)
echo "${GPU_MODE}"
