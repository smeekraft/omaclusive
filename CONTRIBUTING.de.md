# Mitmachen

**Deutsch** · [English](CONTRIBUTING.md)

Danke, dass du mitdenken willst. Omaclusive bleibt bewusst klein und offline.

## Plugins

Ein Plugin ist ein Ordner unter `plugins/<name>/` mit `plugin.json` und Bildern.
Ohne den Ordner verschwindet die Karte. Schau dir `plugins/grundbeduerfnisse/` als Beispiel an.
Für Englisch legst du daneben `plugin.en.json` mit gleicher Form an (nur die Texte übersetzen).

## Tests

Vor einem Pull Request:

```bash
./pruefen.sh
```

Dieselbe Datei läuft in CI (`.github/workflows/pruefen.yml`). Eine vorhandene `config.json` wird beiseitegelegt und danach zurückgelegt.

## Sprachen

Jeder sichtbare oder gesprochene Text muss auf Deutsch und Englisch da sein.

- Python: `from i18n import tr`, dann `tr("Deutscher Text")`. Mit Platzhalter: `tr("Verbunden mit {}").format(name)`.
- JavaScript und HTML: `T("Deutscher Text")` oder `Tf("{} oder {}.", a, b)`.
- Den deutschen Text als Schlüssel in `locales/de.json` und die Übersetzung in `locales/en.json` eintragen
  (gleiche Schlüssel, gleiche Anzahl `{}`). `python3 test_i18n.py` meldet fehlende Einträge.
- Englisch: einfache, kurze Sätze, gut vorlesbar. Keine medizinischen Begriffe.
- Neue feste Ansagen: danach `python3 audio_erzeugen.py` laufen lassen, damit `audio/de` und `audio/en` mitwachsen.
- Neue Sprache: `locales/<code>.json`, `config.example.<code>.json`, Eintrag in `i18n.py` (`SPRACHEN`) und `sprache.js`.

## Wortwahl

Keine medizinischen Begriffe, keine Diagnosen, keine Therapie-Sprache.
Der Hilferuf ist kein Notruf-Ersatz. Das bitte so lassen.

## Datenschutz in Issues

**Bitte keine Gesundheitsdaten und keine persönlichen Angaben in Issues oder Pull Requests**: keine Diagnosen, keine Namen von Nutzenden oder Betreuenden,
keine Fotos von Personen, keine ntfy-Topic-Links, keinen Inhalt deiner `config.json`. Beschreibe das Problem allgemein.
Bei Screenshots: die Platzhalter-Kontakte nehmen, keine echten Personen.

## Kontakt

Issues und Pull Requests hier im Repo. Öffentlicher Name: Smeekraft.

## Verhaltenskodex

Bitte `CODE_OF_CONDUCT.de.md` beachten.
