#!/bin/bash

# Використовуємо системний часовий пояс
# Це найточніший спосіб визначити де знаходиться користувач
TIMEZONE=$(timedatectl show --property=Timezone --value 2>/dev/null)

# Якщо timedatectl не працює, спробувати інші методи
if [ -z "$TIMEZONE" ]; then
    TIMEZONE=$(cat /etc/timezone 2>/dev/null)
fi

# Якщо все ще не вдалося, використати UTC
if [ -z "$TIMEZONE" ]; then
    TIMEZONE="UTC"
fi

# Отримати поточний час в системному часовому поясі
CURRENT_TIME=$(TZ="$TIMEZONE" date "+%H:%M")

# Вивести час
echo "$CURRENT_TIME"
