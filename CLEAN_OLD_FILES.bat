@echo off
rem Run this once, from inside your OLD (Python) LavuLauncher folder, after installing the Rust version of LAVU.
rem It removes what the Rust version no longer needs: the bundled Python runtime, the old modules and the old
rem launcher stub. Your games, settings and play time live in %USERPROFILE%\.lavu_launcher and are NOT touched.
cd /d "%~dp0"
rem Safety check: only an old Python install has a "python" folder or main.py. The NEW version has neither, and its
rem "emulators" folder (RPCS3 and Xenia) must never be deleted, so stop here when this is not an old install.
if not exist python if not exist main.py (
  echo This does not look like an OLD Python version of LAVU ^(no "python" folder and no main.py^).
  echo Nothing was deleted. Do NOT run this file inside the new LAVU folder: it contains the built-in emulators.
  goto :end
)
echo This will delete the old Python files in:  %CD%
echo (python, lavu, emulators, build, installer, main.py, launcher.exe)
set /p OK=Continue? (y/n) 
if /i not "%OK%"=="y" goto :end
if exist python rmdir /s /q python
if exist lavu rmdir /s /q lavu
if exist emulators rmdir /s /q emulators
if exist build rmdir /s /q build
if exist installer rmdir /s /q installer
if exist main.py del /q main.py
if exist launcher.exe del /q launcher.exe
echo Done. Start LavuLauncher.exe.
:end
pause
