# Jolt Glass

A herdr skin: mid-tone sea blue with cream text and a pale yellow accent, over a sea-glass
gradient (bright top right, dark bottom left). The terminal is 40% see-through so the
gradient shows through the text, and panes have a 3px pale border.

![preview](preview.png)

## Install

    ./install.sh

Copies the files into `~/.config/herdr-app` (or `$HERDR_APP_HOME`), backs up anything it
replaces, sets `"theme": "jolt-glass"` in `settings.json`, and switches the window to the
layout. `JOLT_NO_SWITCH=1 ./install.sh` skips the switch. Needs python3.

## Files

| File | What it is |
|---|---|
| `themes/jolt-glass.json` | terminal, ANSI and panel colors |
| `layouts/jolt-glass.json` | clone of herdr's `main` layout with the backdrop, opacity and pane border |
| `backgrounds/jolt-glass/bg-v2.png` | the gradient image (1600x1000) |

## Palette

| Role | Color |
|---|---|
| Terminal background | `#244f72` |
| Text | `#f1ecd6` |
| Accent / cursor | `#ffd93d` (pale focus border `#fff1b8`) |
| Sidebar and tabs (`chrome`) | `#28435a` |
| Canvas | `#142b42` |

## Notes

- If you change the background image, save it under a new file name and update the layout.
  Herdr caches images by path and keeps showing the old one otherwise.
- Tuning knobs in `layouts/jolt-glass.json`: `terminal_opacity` (lower shows more gradient)
  and the pane `border` / `focus` width and color.
- Layout cloned from herdr `main` 0.1.15. To undo, press ctrl-shift-l to switch layouts and
  remove `"theme"` from `settings.json`.
