# VZP Macro

A keyboard and mouse macro utility for Windows 10 and 11, built with Python and PySide6. It has a dark gaming-style dashboard with light-blue accents.

## Features
- **Recording**: records key presses and releases, left/right/middle clicks with cursor position, scroll wheel, and (optionally) mouse movement. Exact timings are kept.
- **Playback**: has a speed multiplier (0.1× to 10×), a repeat count, and a loop-forever option.
- **Hotkey modes**:
  - **Press**: runs once, or as many times as the repeat count says.
  - **Toggle**: press once to start, press again to stop.
  - **Hold**: loops while you hold the key down.
- **Hotkeys**: any keyboard key, or Mouse 4, Mouse 5 or Middle Mouse.
- **Emergency stop**: F12 by default. It stops every running macro and releases any keys or mouse buttons still held down.
- **Editor**: add key taps, mouse clicks and delays; edit any delay inline; set the delay on several rows at once; reorder rows; delete rows or clear the macro.
- **Multiple game profiles**: each profile has its own macros. Only the active profile's hotkeys are live.
- **Import/export**: export single macros or whole profiles as `.json` files.
- **Local storage**: everything is saved automatically to `%APPDATA%\VZP Macro\config.json`. If that file gets corrupted, a backup copy is kept.
- **Safe by design**: it only uses standard OS input APIs (through pynput). There is no process injection, no hidden processes, and no network access.

## Project layout
```
VZP_Macro/
├─ main.py                  entry point (DPI awareness, app icon)
├─ make_icon.py             renders assets/vzp_macro.ico from the drawn logo
├─ VZP Macro.bat           launcher menu: run / build EXE / tests
├─ requirements.txt         runtime deps
├─ requirements-dev.txt     + pyinstaller, pytest
├─ vzp_macro/
│  ├─ models.py             MacroEvent, Macro, Profile, Settings, AppConfig
│  ├─ storage.py            JSON config, import/export
│  ├─ keys.py               key <-> string conversion, display names
│  ├─ engine.py             Recorder, Player (threaded), HotkeyManager
│  └─ ui/
│     ├─ theme.py           stylesheet + VZP logo/icon
│     ├─ widgets.py         status dot, hotkey capture button, dialogs
│     └─ main_window.py     all pages
└─ tests/test_core.py       headless unit tests
```

## Installation (easiest)
Double-click **Install VZP Macro.bat** once. It creates a **VZP Macro** icon on your Desktop and in the Start Menu, and from then on the app opens like any other program.

## Installation (manual)
1. Install **Python 3.10 or newer** from python.org. During setup, tick **"Add Python to PATH"**.
2. Open a terminal in the `VZP_Macro` folder and run:
   ```bat
   py -3 -m venv .venv
   .venv\Scripts\activate
   pip install -r requirements.txt
   python main.py
   ```
   Or just double-click **VZP Macro.bat** and pick **[1] Run**.

> To use macros inside games that run as Administrator, you must start VZP Macro as Administrator too. Windows blocks input from a normal program into an elevated window.

## Building the Windows executable
Three ways:
- Double-click **VZP Macro.bat** and pick **[2]** (folder) or **[3]** (single file).
- In the app: **Settings → Build Windows EXE → Build EXE**.
- By hand:
```bat
.venv\Scripts\activate
pip install -r requirements-dev.txt
python make_icon.py
pyinstaller --noconfirm --clean --name "VZP Macro" --windowed --icon assets\vzp_macro.ico ^
  --hidden-import pynput.keyboard._win32 --hidden-import pynput.mouse._win32 main.py
```
The result is `dist\VZP Macro\VZP Macro.exe`. Zip the whole `dist\VZP Macro` folder to share it.

If you'd rather have a single .exe file, add `--onefile`. It starts more slowly, and some antivirus programs flag one-file PyInstaller builds by mistake.

## How to use
1. Go to **Macros**, click **+ New**, then click **● Record**. Do your inputs, then press **F10** (or click Stop) to finish.
2. Click the **Hotkey** button and press the key you want (Esc clears it). Pick a **Mode**, a **Repeat** count or **Loop**, and a **Speed**.
3. Open **Editor** to adjust timings or to add taps, clicks and delays.
4. Press your hotkey anywhere in Windows. Press **F12** to stop everything.

## Testing
**Automated tests** (no GUI needed):
```bat
pip install -r requirements-dev.txt
python -m pytest -q
```

**Manual checklist** (use Notepad as the target):
| # | Test | Expected |
|---|------|----------|
| 1 | New macro, Record, type `hello`, press F10 | 10 events (5 press + 5 release); the editor shows real delays |
| 2 | Click into Notepad, then click **▶ Play** | `hello` is typed with the same rhythm |
| 3 | Set Repeat to 3, Speed to 2×, then Play | typed 3 times, twice as fast |
| 4 | Bind F6, mode **Toggle**, Loop on, press F6 in Notepad, then F6 again | starts typing repeatedly, then stops |
| 5 | Mode **Hold**, hold F6 | types while held; stops on release |
| 6 | Loop a macro, then press **F12** | stops instantly; the log shows EMERGENCY STOP; no key stays stuck |
| 7 | Record mouse clicks on the desktop, then play | the cursor clicks at the same positions |
| 8 | Editor: + Delay 1000, ▲/▼, Set Delay, Delete | the table updates and playback reflects the changes |
| 9 | Bind the same key to two macros | a warning appears and the second binding is refused |
| 10 | Profiles: create "Game B", Set Active | the macro list switches; the old profile's hotkeys go inactive |
| 11 | Export a macro, delete it, then Import | the macro comes back (its hotkey is cleared if it would clash) |
| 12 | Close and reopen the app | all profiles, macros and settings are kept |
| 13 | Settings: change the emergency key to F11 | F11 now stops macros; F12 no longer does |
| 14 | Dashboard: untick "Global hotkeys enabled" | macro hotkeys do nothing; the emergency stop still works |

## Notes
- Some games with anti-cheat block or ban software-generated input. Check each game's rules before using macros in it.
- The app's own playback is ignored by its hotkey listener and recorder, so a macro can't trigger itself. This relies on pynput 1.8 or newer.
