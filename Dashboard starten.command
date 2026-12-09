#!/bin/bash
# Startet das Pipeline-Dashboard mit der CSV aus diesem Ordner.
# Fenster offen lassen, solange das Dashboard genutzt wird. Beenden: Fenster schließen.
cd "$(dirname "$0")"
PORT=8642
( sleep 1; open "http://localhost:$PORT/Pipeline-Dashboard.html" ) &
exec /usr/bin/python3 -m http.server $PORT --bind 127.0.0.1
