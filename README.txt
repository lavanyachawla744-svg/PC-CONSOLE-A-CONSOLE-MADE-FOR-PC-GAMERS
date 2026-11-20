LAVU PC Console 3.1 (Rust edition)
==================================

A console-style home for your Windows games. Steam and Epic games are found automatically; add other programs,
shortcuts or whole game folders with the "+" tile. The background takes on the colours of the selected game.

START      Double-click LavuLauncher.exe.  (No install of Python or anything else is needed.)
KEYBOARD   Arrows move, Enter plays, F favourite, Tab switches All / Recent / Favourites / Consoles, S settings, Del removes,
           Esc twice exits, F11 toggles fullscreen, right-click a tile for more.
CONTROLLER Xbox pads (and other pads through Steam Input / DS4Windows) work out of the box:
           A play, B back, X remove, Y settings, LB/RB jump, LT/RT switch view, right stick press favourite.

PS3 AND XBOX 360 GAMES
  RPCS3 (PS3) and Xenia Canary (Xbox 360) are built in (folder "emulators"), so there is nothing to install.
  Select the "+" tile, then:
    PS3 game...          an .iso disc image  (plays in RPCS3, https://rpcs3.net)
    PS3 game folder...   an extracted game folder (the one that contains PS3_GAME)
    Xbox 360 game...     an .iso or .xex      (plays in Xenia, https://xenia.jp)
  Pick a PS3 .iso and the game opens by itself: LAVU adds the tile, then starts it in the built-in RPCS3 (no
  RPCS3 window, no extra download). Picking an ISO that is already on the shelf simply plays it.
  To use your own install of an emulator instead, choose it in Settings. For PS3 games LAVU reads the title and cover
  from the disc; for others put a picture named cover.jpg / cover.png next to the file, or use "Set cover image..."
  on the tile.
  FIRST TIME ONLY - PS3 FIRMWARE: no PS3 game can run until Sony's PS3 firmware is installed, and it cannot be
  included with LAVU (it is Sony's software, like games and keys). LAVU takes care of everything else: start a PS3
  game and, if the firmware is not set up yet, LAVU opens Sony's download page (playstation.com) - click the PS3
  system software download (PS3UPDAT.PUP). When the file lands in your Downloads folder LAVU notices it, has
  RPCS3 install it silently (no RPCS3 window, about a minute) and starts your game. A PS3UPDAT.PUP that is already
  on the PC (Downloads, Desktop, Documents, next to LAVU or next to the game) is used straight away. The firmware is
  kept in %USERPROFILE%\.lavu_launcher\rpcs3\dev_flash, outside the program folder, so updating LAVU or moving to a
  new folder does not ask for it again. Settings > "Install PS3 firmware" lets you choose the file yourself.
  Encrypted PS3 disc images (Redump) need their key file: put NAME.dkey (or NAME.key) next to NAME.iso.
  Use only games you own and dumped yourself.


NVIDIA GRAPHICS
  RTX 2050, RTX 3050 (including 3050 Ti) and RTX 4050 desktop / laptop adapters are recognized by the graphics check.
  With "Use NVIDIA RTX / high-performance GPU for games" enabled (Settings), LAVU asks Windows to run RPCS3 and Xenia on
  the high-performance GPU and, before each PS3 game, sets RPCS3 to the Vulkan renderer on your NVIDIA card (only the
  renderer and the empty adapter setting; an adapter you chose yourself is never changed). Install the official NVIDIA
  driver separately. Speed depends mostly on your CPU, the card's memory (4 GB cards struggle with heavy games) and the
  game itself; per-game settings are in RPCS3 (Settings > "Open RPCS3"). No frame rate is guaranteed.

CREDITS
  PC-console interface and console-style gaming experience designed by Lavanya Chawla. RPCS3 and Xenia Canary are
  independent emulator projects; their code and credit belong to their respective developers. See NOTICE.txt.

YOUR DATA  Settings, library and play time are kept in %USERPROFILE%\.lavu_launcher (config.json, launcher.log).
           The format is the same as the earlier Python version, so an old library carries over automatically.

UPGRADING FROM THE PYTHON VERSION
  Install or unzip this version, then run CLEAN_OLD_FILES.bat once from the OLD folder to remove the leftover
  "python" runtime and old modules. Your games and settings are not touched.

TROUBLESHOOTING
  * The launcher records problems in %USERPROFILE%\.lavu_launcher\launcher.log (and crash.log after a crash).
  * Animations use CPU: Settings > Animations > Light or Off on a weak PC.

LICENCE, CREDITS AND TRADEMARKS
  LAVU is free software under the MIT licence (LICENSE.txt). Third-party components, the bundled RPCS3 and Xenia Canary
  emulators, artwork and trademark notices are listed in NOTICE.txt. The start screen and Settings > About LAVU show
  the credits. Game covers and HD backgrounds belong to their publishers; LAVU only displays the ones already on your PC.

Xbox 360 games
--------------
Xenia Canary is built in, just like RPCS3: choose + > Xbox 360 game... (an ISO or .xex) and it starts straight away.
No firmware is needed. The built-in Xenia keeps its settings and saves in %USERPROFILE%\.lavu_launcher\xenia.
Settings > Open Xenia opens its own window for emulator settings.
