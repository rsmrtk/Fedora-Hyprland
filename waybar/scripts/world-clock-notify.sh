#!/bin/bash

la_time=$(TZ="America/Los_Angeles" date +"%H:%M")
chicago_time=$(TZ="America/Chicago" date +"%H:%M")
nyc_time=$(TZ="America/New_York" date +"%H:%M")
rio_time=$(TZ="America/Sao_Paulo" date +"%H:%M")
spain_time=$(TZ="Europe/Madrid" date +"%H:%M")
poland_time=$(TZ="Europe/Warsaw" date +"%H:%M")
germany_time=$(TZ="Europe/Berlin" date +"%H:%M")
ua_time=$(TZ="Europe/Kyiv" date +"%H:%M")
thailand_time=$(TZ="Asia/Bangkok" date +"%H:%M")
vietnam_time=$(TZ="Asia/Ho_Chi_Minh" date +"%H:%M")
bali_time=$(TZ="Asia/Makassar" date +"%H:%M")
korea_time=$(TZ="Asia/Seoul" date +"%H:%M")
japan_time=$(TZ="Asia/Tokyo" date +"%H:%M")

notify-send -t 8000 "World Clock" "\
🇺🇸  Los Angeles   $la_time
🇺🇸  Chicago       $chicago_time
🗽  New York      $nyc_time
🇧🇷  Brazil        $rio_time
─────────────────────
🇪🇸  Spain         $spain_time
🇵🇱  Poland        $poland_time
🇩🇪  Germany       $germany_time
🇺🇦  Ukraine       $ua_time
─────────────────────
🇹🇭  Thailand      $thailand_time
🇻🇳  Vietnam       $vietnam_time
🇮🇩  Bali          $bali_time
🇰🇷  Korea         $korea_time
🇯🇵  Japan         $japan_time"
