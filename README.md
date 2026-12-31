# Esteria Bug Report 2.2.0

Bug report addon for EsteriaWoW and World of Warcraft 3.3.5a compatible clients.

## Installation

1. Copy the `EsteriaBugReport` folder into `Interface/AddOns/`.
2. Verify that `EsteriaBugReport.toc`, `Bindings.xml`, and all `.lua` modules are directly inside that folder.
3. Restart the client or run `/reload`.
4. Open the window with `/bug`, `/ebr`, `/bugreport`, the minimap button, or a custom keybinding under **Key Bindings -> Esteria Bug Report**.

## Usage

- **New Report:** choose category, frequency, template, and optionally language; fill in title, summary, expected behavior, and steps (press `Tab` / `Shift+Tab` to move between fields).
- **Generate preview:** validates the main fields and builds the Markdown report in the active language.
- **Select text:** highlights the report so you can copy it with `Ctrl+C` and paste it into Discord.
- **Save draft:** saves the form, captured context, and generated text in the client's SavedVariables.
- **Drafts:** lets you search, load, duplicate, or delete saved reports.
- `/bug <title>` opens the form with the title prefilled.
- `/bug history` (or `/bug historial`) opens the draft history directly.
- `/bug new` (or `/bug nuevo`) starts a blank report.
- `/bug minimap` (or `/bug minimapa`) toggles the minimap button.
- `/buglang es | en | ru` switches the UI and report language immediately.

## Languages

- Includes **Spanish (`esES`)**, **English (`enUS`)**, and **Russian (`ruRU`)**.
- Auto-detects the client locale via `GetLocale()` on first run (falling back to `enUS` for other client languages) and persists your choice in `EsteriaBugDB.locale`.
- On non-Cyrillic clients, a Cyrillic-capable font is required to avoid missing glyphs in Russian text.

## Automatic Data

The addon attaches character, level, race, class (with language-independent class token), realm, zone, available coordinates, active target/NPC info (including NPC Entry ID), active addons summary, client version/build, resolution/window mode, `farclip`, latency, and FPS. Launcher version and extra graphics details remain manual fields because WoW 3.3.5a provides no standard API to read them from an external launcher.

## Compatibility & Limits

- TOC `30300` (WotLK 3.3.5a client).
- No external libraries or AzerothCore changes required.
- Preserves `EsteriaBugDB` and migrates legacy v1 drafts automatically.
- WoW 3.3.5a's standard API cannot write directly to the clipboard: **Select text** highlights the output so you can press `Ctrl+C`.

## Files

- `EsteriaBugReport.toc`: addon manifest and module load order.
- `Bindings.xml`: optional WoW keybindings (auto-loaded by the client).
- `Locales.lua`: localization tables (`esES`, `enUS`, `ruRU`), categories, frequencies, and report templates.
- `Core.lua`: SavedVariables initialization, v1→v2 migration, localization helper, and shared utilities.
- `Environment.lua`: cached context capture (zone/coords, target NPC, active addons, client/video/network stats).
- `Report.lua`: Markdown report builder and draft size guard.
- `Widgets.lua`: reusable WotLK 3.3.5a UI frames, tooltips, dropdowns, and `Tab` navigation.
- `UI.lua`: main window, form, live preview, searchable draft history, and confirmation dialogs.
- `Minimap.lua`: draggable minimap button.
- `Commands.lua`: unified slash command handlers (`/bug`, `/ebr`, `/bugreport`, `/buglang`).