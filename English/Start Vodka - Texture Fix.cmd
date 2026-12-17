@echo off
setlocal EnableExtensions DisableDelayedExpansion
rem Vodka texture workaround for this launch and its child processes only.
set "LARP_PROMOTE_BINDINGS=0"
set "VTF_DIR=%~dp0"
set "VTF_CHECK="
if /i "%~1"=="--check" (
    set "VTF_CHECK=1"
    if not "%~2"=="" set "VTF_DIR=%~f2"
) else if not "%~1"=="" (
    set "VTF_DIR=%~f1"
)

"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoLogo -NoProfile -NonInteractive -Command ^
  "$ErrorActionPreference='Stop'; try {" ^
  "$dir=$env:VTF_DIR; $launcher=Join-Path $dir 'vodka-launcher.exe'; $game=Join-Path $dir 'vodka.exe';" ^
  "if (!(Test-Path -LiteralPath $launcher -PathType Leaf) -or !(Test-Path -LiteralPath $game -PathType Leaf)) { throw 'Put Start Vodka - Texture Fix.cmd next to vodka-launcher.exe and vodka.exe, or drag their folder onto this file.' };" ^
  "if ($env:LARP_PROMOTE_BINDINGS -ne '0') { throw 'Could not apply the texture setting.' };" ^
  "$busy=@(Get-Process -Name vodka,vodka-launcher -ErrorAction SilentlyContinue);" ^
  "if ($env:VTF_CHECK) { Write-Output ('Checked ' + $launcher + ' | LARP_PROMOTE_BINDINGS=0 | Running Vodka processes: ' + $busy.Count); exit 0 };" ^
  "if ($busy.Count) { throw 'Save your game and close the game and all Vodka launchers, then try again.' };" ^
  "Remove-Item Env:VTF_DIR; Start-Process -FilePath $launcher -WorkingDirectory $dir -WindowStyle Normal -ErrorAction Stop" ^
  "} catch { [Console]::Error.WriteLine($_.Exception.Message); exit 1 }"
if errorlevel 1 (
    if not defined VTF_CHECK pause
    exit /b 1
)
exit /b 0
