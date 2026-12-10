# Wunschliste von Marcel

Meine Wunschliste für Weihnachten und Geburtstag.

**Zur Wunschliste: https://uschimarcel.github.io/Wunschliste-von-Marcel/**

## So funktioniert's

- Such dir einen Wunsch aus und tipp auf **„Ich schenk das“**. Danach sehen alle anderen ihn als vergeben.
- Mit **„Doch nicht“** gibst du ihn wieder frei. Das geht nur auf dem Gerät, auf dem du ihn markiert hast.
- Oben kannst du nach Kategorie filtern, nach Preis sortieren (einmal tippen: günstig zuerst, nochmal: teuer zuerst, nochmal: aus) und mit **„Nur offene“** Vergebenes ausblenden.
- Die Nummer am Bild ist der Platz auf der Liste. Am Handy zeigt dir unten eine kleine Anzeige, wo du gerade bist.

## Admin

Unten auf der Seite gibt es den Link **„Admin“**. Mit dem Admin-Passwort kann man:

- die Reihenfolge ändern (↑ ↓ oder direkt eine Position eintippen),
- Wünsche auf **Verfügbar**, **Vergriffen** oder **Offline** stellen,
- Einträge bearbeiten und neue anlegen, auch mit einer Alternative (z. B. eine kleinere Version),
- eine Vergabe zurücksetzen, falls jemand etwas aus Versehen markiert hat.

Änderungen werden erst mit **„Speichern“** in der Admin-Leiste für alle sichtbar.

## Technik

- Eine einzige Seite: `index.html` (HTML, CSS und JavaScript in einer Datei), gehostet mit GitHub Pages.
- Gestaltet im usc-Stil (Lavendel, Pillen-Buttons, Systemschriften).
- **Produktbilder** liegen im Ordner `.bilder/`. Die Quell-Adressen stehen in `bilder-quellen.json`. Eine GitHub Action (`.github/workflows/bilder.yml`) lädt neue Bilder automatisch herunter, wenn sich diese Datei ändert.
- **Gemeinsamer Stand:** Welche Wünsche vergeben sind (`wunschliste/vergeben.json`) und die Liste selbst, sobald sie im Admin gespeichert wurde (`wunschliste/liste.json`), liegen im Repo `UschiMarcel/grundkurs-daten`.
- Die Seite schreibt dort mit einem fein eingestellten Token, der nur für dieses eine Repo gilt. Der Token ist in der Seite verschlüsselt, das Passwort zum Entschlüsseln steht aber mit drin. Er ist also nicht wirklich geheim, nur vor automatischen Scannern versteckt.
