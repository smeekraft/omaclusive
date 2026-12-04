#!/bin/bash
# Die Prüfliste. README und CONTRIBUTING verweisen hierher, CI ruft sie auf.
set -euo pipefail
cd "$(dirname "$0")"

sicher=$(mktemp -d)
had_cfg=0
had_bak=0
if [ -f config.json ]; then cp -a config.json "$sicher/config.json"; had_cfg=1; fi
if [ -f config.json.bak ]; then cp -a config.json.bak "$sicher/config.json.bak"; had_bak=1; fi

restore() {
  status=$?
  if [ "$had_cfg" -eq 1 ]; then
    cp -a "$sicher/config.json" config.json
  else
    rm -f config.json
  fi
  if [ "$had_bak" -eq 1 ]; then
    cp -a "$sicher/config.json.bak" config.json.bak
  else
    rm -f config.json.bak
  fi
  rm -rf "$sicher"
  exit "$status"
}
trap restore EXIT

# test_modi.py bricht ab, wenn hier schon eine config.json liegt.
rm -f config.json config.json.bak

run() {
  echo "== $* =="
  "$@"
}

run node --check app.js
run node --check pfad.js
run node --check sitzung.js
run node --check sprache.js
run node test_pfad.js
run python3 test_ton.py
run python3 test_farbe.py
run python3 test_sprache.py
run python3 test_hilferuf.py
run python3 test_praxis.py
run python3 test_i18n.py
run python3 test_stimmen.py
run python3 test_bildstil.py
run python3 test_tempo.py
run python3 test_ansage.py
run python3 test_audio.py
run node test_i18n.js
run python3 test_modi.py
run python3 test_sitzung.py
run python3 test_eingabe_kanal.py
run python3 test_kein_cookie.py
run node --experimental-websocket test_sitzung_browser.js
run node --experimental-websocket test_editor.js
run python3 test_pflege.py
run python3 test_fernsehen.py
run node --experimental-websocket test_eingabe.js
