#!/bin/bash

# Colors
RED="\033[1;31m"
GREEN="\033[1;32m"
YELLOW="\033[1;33m"
BLUE="\033[1;34m"
CYAN="\033[1;36m"
WHITE="\033[1;37m"
RESET="\033[0m"

# Detect Desktop Environment
DE_NAME=${XDG_CURRENT_DESKTOP:-"Unknown"}

format_uptime() {
    total_seconds=$(awk '{print int($1)}' /proc/uptime)

    seconds=$((total_seconds % 60))
    minutes=$(( (total_seconds / 60) % 60 ))
    hours=$(( (total_seconds / 3600) % 24 ))
    days=$(( (total_seconds / 86400) % 30 ))
    months=$(( (total_seconds / 2592000) % 12 ))
    years=$(( total_seconds / 31536000 ))

    result=""

    [ $years -gt 0 ] && result+="$years Year(s) "
    [ $months -gt 0 ] && result+="$months Month(s) "
    [ $days -gt 0 ] && result+="$days Day(s) "
    [ $hours -gt 0 ] && result+="$hours Hour(s) "
    [ $minutes -gt 0 ] && result+="$minutes Minute(s) "

    result+="and $seconds Second(s)"

    echo "$result"
}

while true; do
    clear

    USER_NAME=$(whoami)
    HOST_NAME=$(hostname)
    OS_NAME=$(uname -o)
    KERNEL=$(uname -r)
    SHELL_NAME=$(basename "$SHELL")

    UPTIME=$(format_uptime)
    CURRENT_TIME=$(date +"%H:%M:%S")

    RAM=$(free -h | awk '/Mem:/ {print $3 " / " $2}')
    SWAP=$(free -h | awk '/Swap:/ {print $3 " / " $2}')
    DISK=$(df -h / | awk 'NR==2 {print $3 " / " $2}')

    # CPU info
    CPU=$(grep -m 1 'model name' /proc/cpuinfo | cut -d ':' -f2)

    # Load average
    LOAD=$(uptime | awk -F'load average:' '{ print $2 }')

    # Resolution (if available)
    RES=$(xdpyinfo 2>/dev/null | awk '/dimensions/{print $2}' || echo "Unknown")

    echo -e "${CYAN}==== Azurion Fetch ====${RESET}"
    echo ""
    echo -e "${GREEN}User:${RESET} $USER_NAME"
    echo -e "${GREEN}Host:${RESET} $HOST_NAME"
    echo -e "${GREEN}OS:${RESET} $OS_NAME"
    echo -e "${GREEN}Kernel:${RESET} $KERNEL"
    echo -e "${GREEN}DE:${RESET} $DE_NAME"
    echo -e "${GREEN}Shell:${RESET} $SHELL_NAME"
    echo ""
    echo -e "${YELLOW}Uptime:${RESET} $UPTIME"
    echo -e "${YELLOW}Time:${RESET} $CURRENT_TIME"
    echo -e "${YELLOW}Load:${RESET} $LOAD"
    echo ""
    echo -e "${BLUE}CPU:${RESET} $CPU"
    echo -e "${BLUE}Memory:${RESET} $RAM"
    echo -e "${BLUE}Swap:${RESET} $SWAP"
    echo -e "${BLUE}Disk:${RESET} $DISK"
    echo -e "${BLUE}Resolution:${RESET} $RES"
    echo ""
    echo -e "${RED}Refreshing... (Ctrl+C to exit)${RESET}"

    sleep 1
done
