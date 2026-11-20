Built-in emulators
==================
LAVU PC Console ships with two emulators so PS3 and Xbox 360 tiles work out of the box.
They are unmodified official builds, included under their own open-source licences.

  rpcs3\    RPCS3 (PlayStation 3)  v0.0.43-20581-fd027c99
            https://rpcs3.net  -  source: https://github.com/RPCS3/rpcs3
            Licence: GNU GPL v2 (see rpcs3\LICENSE.txt). The complete source code of this exact
            build is available at the GitHub address above.

  xenia\    Xenia Canary (Xbox 360)  build 02d2cb5
            https://xenia.jp  -  source: https://github.com/xenia-canary/xenia-canary
            Licence: BSD 3-Clause (see xenia\LICENSE.txt).

All credit for the emulators belongs to the RPCS3 and Xenia developers and contributors.
LAVU is not affiliated with them.

NOT included (and never will be): games, PS3 system firmware (PS3UPDAT.PUP), Xbox 360 keys or dumps.
You need to supply your own, legally dumped from hardware you own. For PS3, download Sony's official
PS3UPDAT.PUP once: the first time you start a PS3 game LAVU opens Sony's download page, notices the file
in your Downloads folder, has RPCS3 install it silently and starts the game - there is no need to open RPCS3
yourself. (Firmware you install is kept in %USERPROFILE%\.lavu_launcher\rpcs3\dev_flash.)


To update an emulator, replace the contents of its folder with a newer official build (keep the exe name:
rpcs3.exe / xenia_canary.exe). To use your own install instead, pick it in LAVU Settings.
