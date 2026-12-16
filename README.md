# LAVU PC Console

**A Rust-based Windows PC game launcher that brings Steam, Epic Games, folder-based PC games, PlayStation 3 and Xbox 360 games into one controller-friendly interface.**

LAVU is built around a simple idea: make a Windows PC feel more like a living-room gaming console without taking away the flexibility of a PC. It provides a unified game library, local player profiles, controller navigation, dashboard customisation and built-in emulator integration.

> **Current packaged version reviewed:** 3.5.0 (Windows x64)

## What LAVU does

### One library for your PC games

- Automatically detects installed games from **Steam** and **Epic Games**.
- Lets you add Windows programs, shortcuts and game folders.
- Watches selected game folders and can scan for newly installed games.
- Organises the library with recently played, favourites, recently added, platform filters and sorting.
- Supports adding common Windows launch targets (`.exe`, `.lnk`, `.url`, `.bat` and `.cmd`).

### PlayStation 3 and Xbox 360 integration

LAVU includes unmodified official emulator builds, so supported console-game entries can be launched from the same library:

| Platform | Emulator included | Packaged build |
|---|---|---|
| PlayStation 3 | [RPCS3](https://rpcs3.net/) | `0.0.43-20644-3bfac607` |
| Xbox 360 | [Xenia Canary](https://xenia.jp/) | `02d2cb5` |

LAVU supports PS3 disc images and extracted game folders, and Xbox 360 disc images and `.xex` files. Emulator compatibility and performance depend on the game, emulator version and PC hardware.

### Controller-first interface

- Xbox and PlayStation controllers can connect over USB or Bluetooth.
- Navigate the dashboard and library using a controller.
- Configure controller button mappings and button prompts.
- Return to LAVU from a running game using the configured controller shortcut.

### Profiles and personalisation

- Multiple local player profiles with gamertags.
- Profile-specific playtime and gaming-session tracking.
- Dashboard themes, accent colours, wallpapers and game artwork.
- Adjustable tile size, interface scale, animations and sound effects.
- Recently played, favourites and most-played views.

### System and performance options

- Game Mode can close background applications to free memory while playing.
- Optional high-performance GPU selection for supported systems.
- Fullscreen and windowed display modes.
- Quick menu for common actions such as volume, display settings and exiting LAVU.

Performance varies by computer, graphics drivers, emulator and game. GPU preference settings do not guarantee a particular frame rate.

## Download and install

1. Open this repository's **Releases** page.
2. Download the latest Windows x64 release ZIP.
3. Extract the **entire** ZIP to a folder on your PC.
4. Open the `LAVU-3.5` folder and run `LavuLauncher.exe`.
5. Keep the `emulators` folder beside `LavuLauncher.exe`. Do not move the launcher executable out of the extracted folder.
6. Create a local profile, then add games or let LAVU scan Steam, Epic Games and your selected game folders.

The inspected 3.5.0 package contains a Windows x64 executable and the emulator folders. It is a portable-style extracted folder; the provided package does not include a separate installer.

## First-time PS3 setup

PS3 games require Sony's official PS3 system software. The first time you start a PS3 game, LAVU guides you through downloading and installing `PS3UPDAT.PUP` from Sony. You can also provide a copy you already have through LAVU's firmware setup.

Official Sony instructions: [PS3 system software](https://www.playstation.com/support/hardware/ps3/system-software/).

## Important: games, firmware and keys are not included

LAVU does **not** include game files, game dumps, PS3 firmware, Xbox 360 keys or copyrighted game artwork. You must provide your own legally obtained game files and any required console data. Follow the laws that apply in your jurisdiction and the documentation of the relevant emulator.

## Local data

LAVU stores its profiles, settings and playtime locally under:

```text
%USERPROFILE%\.lavu_launcher
```

The inspected package describes these details as remaining on the PC. Back up this folder before reinstalling Windows or manually changing LAVU's local data.

## Technology

The packaged application identifies itself as a Rust application. Its embedded build information references technologies including:

- **Rust** for the desktop application.
- **SQLite** / `rusqlite` for local data storage.
- **Open Sans** for typography.
- `winit`, `softbuffer`, `tiny-skia`, `fontdue` and `image` for desktop rendering and assets.
- `argon2`, `sysinfo`, `rfd` and `gilrs` for supporting application features.

This list describes technologies identified in the packaged build; it is not a complete dependency manifest. Refer to the source repository's dependency files for exact versions.

## Source code and building

The LAVU 3.5.0 ZIP inspected for this README is a **prebuilt Windows distribution**. It contains `LavuLauncher.exe` and the emulator folders, but it does not contain the Rust source tree or a `Cargo.toml` manifest. Therefore, a source-build command cannot be verified from that ZIP alone.

If the source is published in this repository, keep the Rust source, `Cargo.toml` and `Cargo.lock` in the repository and add build instructions that have been tested against that exact source revision and toolchain. Do not use the release ZIP as a substitute for the source tree.

## Troubleshooting

- **LAVU cannot find its built-in emulator:** re-extract the full release ZIP and keep the `emulators` folder beside `LavuLauncher.exe`.
- **A game does not appear:** run the Steam/Epic scan or add the program, shortcut, disc image or game folder manually.
- **A PS3 game does not start:** complete the one-time Sony firmware setup and check that the game files are valid for RPCS3.
- **An Xbox 360 game does not start:** check Xenia's compatibility information and ensure any required game data is available.
- **A controller is not detected:** check the USB/Bluetooth connection and the controller settings in LAVU.
- **A launch fails:** check the generated `launcher.log` and include the relevant details when reporting a bug. Remove personal information from logs before sharing them.

For bug reports and feature requests, use this repository's **Issues** tab. Include your LAVU version, Windows version, hardware, steps to reproduce and relevant log output.

## Emulator credits and licensing

LAVU is not affiliated with Microsoft, Sony, Valve, Epic Games, NVIDIA, RPCS3 or Xenia. All product names and trademarks belong to their respective owners.

- **LAVU's own code and interface:** MIT License. See [`LICENSE`](LICENSE) in the source repository.
- **RPCS3:** GNU General Public License v2. Its licence is included in the emulator folder. RPCS3 project: [github.com/RPCS3/rpcs3](https://github.com/RPCS3/rpcs3). The exact source revision identified for the bundled build is [3bfac607760d39dcdbe77eb137ab6dbb723b3b36](https://github.com/RPCS3/rpcs3/tree/3bfac607760d39dcdbe77eb137ab6dbb723b3b36).
- **Xenia Canary:** BSD 3-Clause License. Its licence is included in the emulator folder. Xenia Canary project: [github.com/xenia-canary/xenia-canary](https://github.com/xenia-canary/xenia-canary).
- The emulator binaries in the inspected LAVU package are identified as unmodified official builds. All emulator credit belongs to their respective developers and contributors.

**Important for maintainers:** the LAVU licence text refers to a `NOTICE.txt` covering third-party Rust libraries and the Open Sans font, but that file was not present in the ZIP inspected for this README. Add and verify the complete third-party notices before publishing or redistributing a release. Do not assume LAVU's MIT licence replaces the licences of bundled components.

## Feedback

LAVU is an evolving project. Suggestions, reproducible bug reports and thoughtful feature requests are welcome through the repository's Issues page.
