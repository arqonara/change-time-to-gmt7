#!/bin/bash

if [[ $EUID -ne 0 ]]; then
   echo "run script with root or sudo."
   exit 1
fi

TARGET_TZ="Asia/Jakarta"

echo "[...] configuring timezone to $TARGET_TZ (GMT+7)"

if command -v timedatectl &> /dev/null; then
    timedatectl set-timezone $TARGET_TZ
    echo "[OK] Timezone managed using timedatectl."
else
    if [ -f "/usr/share/zoneinfo/$TARGET_TZ" ]; then
        mv /etc/localtime /etc/localtime.backup 2>/dev/null
        ln -sf /usr/share/zoneinfo/$TARGET_TZ /etc/localtime
        echo "[OK] Timezone managed using symbolic link."
    else
        echo "Error: Zoneinfo untuk $TARGET_TZ tidak ada di OS."
        exit 1
    fi
fi

echo "-------------------------------------"
echo "Finished!"
echo "Server Time Saat Ini:"
date
echo "-------------------------------------"
