#!/bin/bash

STATE_FILE="/tmp/waybar-clock-state"

if [ "$1" = "toggle" ]; then
    if [ -f "$STATE_FILE" ]; then
        rm "$STATE_FILE"
    else
        touch "$STATE_FILE"
    fi
    pkill -RTMIN+12 waybar
    exit 0
fi

ua_time=$(TZ="Europe/Kiev" date +"%H:%M")
ua_date=$(TZ="Europe/Kiev" date +"%a %d %B %Y")

if [ -f "$STATE_FILE" ]; then
    # Date mode — show date, tooltip = calendar
    cal_output=$(TZ="Europe/Kiev" cal)
    today=$(TZ="Europe/Kiev" date +"%e" | tr -d ' ')
    # Highlight today in calendar
    cal_highlighted=$(echo "$cal_output" | sed "s/\b${today}\b/<b><u>${today}<\/u><\/b>/")
    tooltip="🇺🇦 $ua_date\n\n$cal_highlighted"
    echo "{\"text\": \"🇺🇦 $ua_date\", \"tooltip\": \"$tooltip\", \"class\": \"world-clock-date\"}"
else
    # Time mode — show time, tooltip = world clocks
    la_time=$(TZ="America/Los_Angeles" date +"%H:%M")
    chicago_time=$(TZ="America/Chicago" date +"%H:%M")
    nyc_time=$(TZ="America/New_York" date +"%H:%M")
    rio_time=$(TZ="America/Sao_Paulo" date +"%H:%M")
    spain_time=$(TZ="Europe/Madrid" date +"%H:%M")
    poland_time=$(TZ="Europe/Warsaw" date +"%H:%M")
    germany_time=$(TZ="Europe/Berlin" date +"%H:%M")
    thailand_time=$(TZ="Asia/Bangkok" date +"%H:%M")
    vietnam_time=$(TZ="Asia/Ho_Chi_Minh" date +"%H:%M")
    bali_time=$(TZ="Asia/Makassar" date +"%H:%M")
    korea_time=$(TZ="Asia/Seoul" date +"%H:%M")
    japan_time=$(TZ="Asia/Tokyo" date +"%H:%M")

    tooltip="LA  Los Angeles   $la_time\n"
    tooltip+="🇺🇸  Chicago       $chicago_time\n"
    tooltip+="🗽  New York      $nyc_time\n"
    tooltip+="🇧🇷  Brazil        $rio_time\n"
    tooltip+="─────────────────────\n"
    tooltip+="🇪🇸  Spain         $spain_time\n"
    tooltip+="🇵🇱  Poland        $poland_time\n"
    tooltip+="🇩🇪  Germany       $germany_time\n"
    tooltip+="🇺🇦  Ukraine       $ua_time\n"
    tooltip+="─────────────────────\n"
    tooltip+="🇹🇭  Thailand      $thailand_time\n"
    tooltip+="🇻🇳  Vietnam       $vietnam_time\n"
    tooltip+="🇮🇩  Bali          $bali_time\n"
    tooltip+="🇰🇷  Korea         $korea_time\n"
    tooltip+="🇯🇵  Japan         $japan_time"

    echo "{\"text\": \"🇺🇦 $ua_time\", \"tooltip\": \"$tooltip\", \"class\": \"world-clock\"}"
fi
