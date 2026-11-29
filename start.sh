#!/bin/bash
set -e

: "${VNC_PASSWORD:?Set VNC_PASSWORD in Railway Variables}"
: "${RDP_PASSWORD:?Set RDP_PASSWORD in Railway Variables}"

PORT="${PORT:-8080}"
DESKTOP_USER="railway"

echo "${DESKTOP_USER}:${RDP_PASSWORD}" | chpasswd

mkdir -p /var/run/dbus /run/xrdp

Xvfb :1 -screen 0 1280x800x24 -ac &
sleep 2

su - railway -c \
  'DISPLAY=:1 dbus-launch --exit-with-session startxfce4' &

sleep 4

x11vnc -display :1 \
  -forever \
  -shared \
  -rfbport 5900 \
  -passwd "$VNC_PASSWORD" \
  -localhost &

/ usr/sbin/xrdp-sesman
