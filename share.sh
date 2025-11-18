#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: $0 <path-to-apk>"
  exit 1
fi

FILEPATH="$1"

if [ ! -f "$FILEPATH" ]; then
  echo "Error: File does not exist: $FILEPATH"
  exit 1
fi

DIR=$(dirname "$FILEPATH")
FILE=$(basename "$FILEPATH")

cd "$DIR" || exit 1

echo "Starting HTTP server in $DIR ..."
python3 -m http.server 8000 &
SERVER_PID=$!

trap "echo; echo 'Stopping server...'; kill $SERVER_PID; exit 0" INT

sleep 1

IP=$(ip route get 1.1.1.1 | awk '{print $7; exit}')

echo
echo "Scan this QR code to download your file:"
qrencode -t ANSIUTF8 "http://$IP:8000/$FILE"

echo
echo "Direct link: http://$IP:8000/$FILE"
echo
echo "Press Ctrl+C to stop the server."

wait $SERVER_PID

