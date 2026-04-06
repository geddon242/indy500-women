#!/bin/bash
# Serve the Indy 500 gallery on your local network
# Double-click this file in Finder to start the server (macOS)

cd "$(dirname "$0")"

PORT=8765

echo ""
echo "========================================"
echo "  Indy 500 Gallery — Local Server"
echo "========================================"
echo ""

# Find the 192.168.x.x address specifically
IP=$(ifconfig | grep 'inet ' | awk '{print $2}' | grep '^192\.168\.' | head -1)

echo "  Gallery is live at:"
echo ""
echo "    http://localhost:$PORT/gallery.html"

if [ -n "$IP" ]; then
  echo "    http://$IP:$PORT/gallery.html   <-- share this one"
else
  echo ""
  echo "  (Could not detect LAN IP — try: ipconfig getifaddr en0)"
fi

echo ""
echo "  Press Ctrl+C to stop."
echo "========================================"
echo ""

python3 -m http.server $PORT
