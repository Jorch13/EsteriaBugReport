# Esteria Bug Report 2.1.0

Bug report addon for EsteriaWoW and World of Warcraft 3.3.5a compatible clients.

## Installation

1. Copy the `EsteriaBugReport` folder into `Interface/AddOns/`.
2. Verify that `EsteriaBugReport.toc`, `Locales.lua`, and `Core.lua` are directly inside that folder.
3. Restart the client or run `/reload`.
4. Open the window with `/bug` or `/bugreport`.

## Usage

- **New Report:** choose category, frequency, and optionally language; fill in title, summary, expected behavior, and steps.
- **Generate preview:** validates the main fields and builds the Markdown report in the active language.
- **Select text:** highlights the report so you can copy it with `Ctrl+C` and paste it into Discord.
- **Save draft:** saves the form, captured context, and generated text in the client's SavedVariables.
- **Drafts:** lets you load or delete saved reports.
- `/bug history` (or `/bug historial`) opens the draft history directly.
- `/bug new` (or `/bug nuevo`) starts a blank report.
- `/buglang es | en | ru` switches the UI and report language immediately.

## Languages

- Includes **Spanish (`esES`)**, **English (`enUS`)**, and **Russian (`ruRU`)**.
- Auto-detects the client locale via `GetLocale()` on first run and persists your choice in `EsteriaBugDB.locale`.
- On non-Cyrillic clients, a Cyrillic-capable font is required to avoid missing glyphs in Russian text.

## Automatic Data

The addon attaches character, level, race, class, realm, zone, available coordinates, client version/build, resolution, latency, and FPS. Launcher version and extra graphics details remain manual fields because WoW 3.3.5a provides no standard API to read them from an external launcher.

## Compatibility & Limits

- TOC `30300` (WotLK 3.3.5a client).
- No external libraries or AzerothCore changes required.
- Preserves `EsteriaBugDB` and the legacy `drafts` structure so reports from earlier versions remain in history.
- WoW 3.3.5a's standard API cannot write directly to the clipboard: **Select text** highlights the output so you can press `Ctrl+C`.

## Files

- `EsteriaBugReport.toc`: addon manifest and load order (`Locales.lua` before `Core.lua`).
- `Locales.lua`: localization tables (`esES`, `enUS`, `ruRU`) and category/frequency labels.
- `Core.lua`: UI, context capture, Markdown generation, language switcher, and draft persistence.