# Spotify Ad Restarter (AutoHotkey v2)

A lightweight Windows automation tool built with **AutoHotkey v2** that detects Spotify ads in real time, silently restarts the Spotify desktop client in the background, and automatically resumes playback.

## Features
- **Automatic Ad Detection:** Monitors Spotify window titles in the background without interfering with active work.
- **Silent Restart:** Terminates and relaunches Spotify minimized (`--minimized`) so it doesn't interrupt your screen.
- **Auto-Resume Playback:** Automatically resumes your track once Spotify finishes reloading.
- **Manual Hotkey:** Press `Ctrl + O` anytime to manually trigger a quick background restart.

## Requirements
- Windows 10 / 11
- [Spotify Desktop App](https://www.spotify.com/download/windows/) (Standard installer)
- [AutoHotkey v2.0+](https://www.autohotkey.com/) *(only required if running the `.ahk` script directly)*

## Installation & Usage

### Option 1: Standalone Executable (`.exe`) — No installation needed
1. Go to the [**Releases**](../../releases) section on the right.
2. Download the latest `restart_spotify.exe`.
3. Double-click to run it in the background (a green **H** icon will appear in your system tray).

### Option 2: Run from Source (`.ahk`)
1. Install **AutoHotkey v2.0**.
2. Download `restart_spotify.ahk` from this repository.
3. Double-click `restart_spotify.ahk` to start monitoring.

## Disclaimer
> Because compiled AutoHotkey `.exe` files are unsigned, Windows SmartScreen or browsers may show a warning on download. You can inspect the full source code in `restart_spotify.ahk` and compile it yourself using Ahk2Exe.

## License
This project is licensed under the MIT License.
