#!/bin/sh
# This executable only runs in the screenshot sandbox.
case "$3" in
  */spotify-mini/macos.jxa) file="$HERDR_APP_HOME/data/spotify-demo.json" ;;
  */spotify-mini/music.jxa)
    file="$HERDR_APP_HOME/data/music-demo.json"
    if [ "$4" = playlists ]; then
      echo '{"ok":true,"playlists":[{"id":"1","name":"Late night radio"},{"id":"2","name":"Weekend drive"},{"id":"3","name":"Sunday morning"}]}'
      exit
    fi ;;
  *) printf '%s\n' "$0 $*" >> "$(dirname "$0")/../stub.log"; exit 1 ;;
esac
case "$4" in
  wait) sleep 2 ;;
  state) ;;
  *) printf '%s\n' "$4" >> "$HERDR_APP_HOME/data/spotify-demo-actions"; echo '{"ok":true}'; exit ;;
esac
if [ -f "$file" ]; then cat "$file"; else echo '{"ok":true,"running":false}'; fi
