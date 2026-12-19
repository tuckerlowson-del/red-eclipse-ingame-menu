# Red Eclipse in-game menu concept (Linux)

A visual-only design for **Red Eclipse 2.0.0**. It uses the game's native interface. Bots and weapons tabs are mockups: they do not change bot difficulty or give weapons.

## Installation

1. Download the Linux package from the GitHub Actions run and unpack it.
2. Find your active game home directory in Red Eclipse's startup console (often `~/.redeclipse` or a subdirectory).
3. Run `bash install.sh /path/to/your/game/home`. This copies one file and does not edit existing settings. It refuses to overwrite an existing file.
4. In Red Eclipse's console, enter `/exec re-menu-design.cfg` and then `/re_menu_design_open`. To use F9 for this session, enter `/bind F9 [re_menu_design_open]`. This replaces any existing F9 binding; check `/getbind F9` first. Escape closes the menu.

For automatic loading in future sessions, add `exec "re-menu-design.cfg"` and `bind F9 [re_menu_design_open]` to your active home directory's `autoexec.cfg`, after backing it up.

## Compatibility and testing

Written against the official v2.0.0 UI source. Other releases can differ. GitHub Actions checks and packages the files, but this is not a game runtime or visual test; an in-game test is still needed. This is not a Windows .exe; Red Eclipse loads the menu as a game configuration file on Linux.
