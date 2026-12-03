# ZettelTodo

**ZettelTodo** ist ein Rofi-basierter **Org-Mode-Aufgaben- & Termin-Manager** für Linux (Wayland / Niri & X11).  
Alle Aufgaben werden nativ in **`~/org/todo.org`** im Standard-Org-Format (`* TODO` / `* DONE`, `DEADLINE: <YYYY-MM-DD>`) gespeichert – vollständig kompatibel mit **Emacs Org-Agenda** und **ZettelNotes**.

> Fork & Weiterentwicklung von [ButterTodo](https://github.com) (GPL-2.0) – angepasst an Org-Mode (`~/org/todo.org`).

---

## Features

- **Natives Org-Mode-Format (`~/org/todo.org`)**
  - Aufgaben werden als echte Org-Headlines gespeichert (`* TODO Aufgabe DEADLINE: <2026-12-10> *(added: 2026-12-03)*`).
  - Nahtloses Zusammenspiel mit **Doom Emacs / Org-Agenda** und **ZettelNotes** (inkl. `[[denote:ID][Titel]]`-Links).
- **Flexible Datums- & Zeiteingabe**
  - Unterstützt natürliche Angaben wie `tomorrow`, `friday 17:00`, `+3d` oder `2026-12-15` über `--due` oder inline mit `@` (z. B. `Backup prüfen @sunday 18:00`).
- **Überfälligkeits-Warnung & Erinnerungen**
  - Markiert überfällige Aufgaben im Rofi-Menü automatisch (`🔔`) und unterstützt Desktop-Benachrichtigungen per `systemd --user`-Timer (`zetteltodo-check.timer`).
- **Quick-Add-Popup (`--quick`)**
  - Kompakter 2-Schritt-Launcher für Tastenbindungen unter Niri (1. Aufgabe eingeben → 2. optionales Fälligkeitsdatum eingeben).

---

## Installation

```bash
git clone git@github.com:cigel-dev/zetteltodo.git ~/Projekte/zetteltodo
cd ~/Projekte/zetteltodo
./install.sh
```

Optional: Automatische Erinnerung alle 30 Minuten aktivieren:
```bash
systemctl --user enable --now zetteltodo-check.timer
```

Installierte Pfade:
- Skript: `~/.local/bin/zetteltodo`
- Rofi-Themes: `~/.config/zetteltodo/theme.rasi` & `quick.rasi`
- Org-Aufgabendatei: `~/org/todo.org`

---

## Verwendung (CLI & Rofi)

### Rofi-Oberfläche
```bash
zetteltodo             # Aufgabenliste in Rofi öffnen
zetteltodo --quick     # Quick-Add-Popup (für Keybinds)
zetteltodo --due       # Nur fällige & überfällige Aufgaben anzeigen
```

### Kommandozeile (CLI)
```bash
zetteltodo add "Niri-Config aufräumen"
zetteltodo add "Steuerunterlagen prüfen" --due "friday 17:00"
zetteltodo add "System-Update @tomorrow"
zetteltodo list        # todo.org anzeigen
zetteltodo done 1      # Aufgabe 1 als DONE markieren
zetteltodo undo        # Letzte Änderung rückgängig machen
```

---

## Integration mit Niri & ZettelNotes

### Beispiel-Keybinds für Niri (`~/.config/niri/config.kdl`)
```kdl
binds {
    Mod+T       { spawn "zetteltodo"; }
    Mod+Shift+T { spawn "zetteltodo" "--quick"; }
}
```

### Verknüpfung mit ZettelNotes
- Aus **ZettelNotes** heraus lassen sich sowohl **Inbox-Notizen** direkt als Aufgabe nach `~/org/todo.org` übergeben als auch **Follow-up-Todos** mit klickbarem `[[denote:ID][Titel]]`-Backlink aus jedem Denote-Zettel erstellen.

---

## Lizenz & Credits

Veröffentlicht unter der **GNU General Public License v2.0 (GPL-2.0)** – siehe [LICENSE](LICENSE).  
Ursprüngliche Codebasis: [ButterTodo](https://github.com) von Drew (JustAGuyLinux).
