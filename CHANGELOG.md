# Changelog

## 2.2.0
### Added
- Modularized codebase into `Core.lua`, `Environment.lua`, `Report.lua`, `Widgets.lua`, `UI.lua`, `Minimap.lua`, and `Commands.lua`.
- Added `Bindings.xml` keybindings to toggle the window or start a blank report.
- Added draggable native minimap button (`/bug minimap` to toggle visibility).
- Added report templates (`Quest/NPC`, `Combat/Spell`, `Item/Loot`, `UI/Lua`) and `Addons` category.
- Added real-time search bar and **Duplicate** button in the Drafts tab.
- Added `Tab` / `Shift+Tab` field navigation, unsaved changes indicator (`*`), tooltips on action buttons, and confirmation dialog before clearing history.
- Added target/NPC info (including WotLK Entry ID), active addons summary, window mode, and `farclip` to captured environment.
- Added `/bug` alias, `/bug new` (`/bug nuevo`), and `/bug <title>` prefill support.

### Fixed
- Fixed `/bug history` / `/bugreport history` not switching to the Drafts tab.
- Fixed `SetMapToCurrentZone()` hijacking an open `WorldMapFrame` and reading `mapID` after restoring the previous map.
- Fixed draft ID collisions via monotonic counter (`DB.nextDraftId`).
- Fixed `level = 0` and `latency = 0` rendering in Markdown reports.
- Synced manual edits in the Preview box with the character counter and draft saving.
- Prevented saving completely empty drafts.

## 2.1.0
- Added `esES`, `enUS`, and `ruRU` localization with `/buglang` and automatic environment capture.