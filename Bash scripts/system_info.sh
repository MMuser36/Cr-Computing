#!/bin/bash
# =====================================================
# system_info.sh - system health report
# Works on Raspberry Pi OS (full report) and macOS.
#
# AI Tool Used: Claude Opus 5.5 (Anthropic), 8 Dec 2026
#   Generated the script; I read through it and tested it on my Mac.
# Documentation: Recorded in ai-collaboration-log.md
# =====================================================

echo "=== System Report ==="
echo "Date:      $(date '+%Y-%m-%d %H:%M:%S')"
echo "Hostname:  $(hostname)"
echo "User:      $USER"
echo "Kernel:    $(uname -s) $(uname -r)"

# Linux distribution name (Raspberry Pi OS has this file)
if [ -f /etc/os-release ]; then
    . /etc/os-release
    echo "OS:        $PRETTY_NAME"
fi

# Board model - only exists on a Raspberry Pi
if [ -f /proc/device-tree/model ]; then
    echo "Model:     $(tr -d '\0' < /proc/device-tree/model)"
fi

# CPU temperature - vcgencmd only exists on a Raspberry Pi
if command -v vcgencmd >/dev/null 2>&1; then
    echo "CPU temp:  $(vcgencmd measure_temp | cut -d= -f2)"
else
    echo "CPU temp:  (vcgencmd not found - not a Raspberry Pi)"
fi

echo ""
echo "--- Uptime ---"
uptime

echo ""
echo "--- Disk usage ---"
df -h /

echo ""
echo "--- Memory ---"
if command -v free >/dev/null 2>&1; then
    free -h
else
    echo "(free not available on this system - run on the Pi)"
fi

echo ""
echo "--- IP address ---"
hostname -I 2>/dev/null || ipconfig getifaddr en0 2>/dev/null || echo "(no address found)"

echo ""
echo "Report complete."
