#!/bin/sh
# Affiche le client JavaFX dans le navigateur : ecran virtuel -> VNC -> noVNC (port 6080)
export DISPLAY=:1
rm -f /tmp/.X1-lock
Xvfb :1 -screen 0 1280x800x24 -nolisten tcp &
sleep 2
openbox &
x11vnc -display :1 -localhost -forever -shared -nopw -quiet -rfbport 5900 &
websockify --web /usr/share/novnc 6080 localhost:5900 &
exec java -Dprism.order=sw -Dveloce.notifications=false -Dveloce.hote="${BACKEND_HOST:-localhost}" -Dveloce.port="${BACKEND_PORT:-5910}" -jar app.jar
