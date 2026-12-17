@echo off
setlocal EnableExtensions DisableDelayedExpansion
rem El ajuste de texturas solo se aplica a Vodka y a los procesos que inicia en esta partida.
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
  "if (!(Test-Path -LiteralPath $launcher -PathType Leaf) -or !(Test-Path -LiteralPath $game -PathType Leaf)) { throw 'Copia Iniciar Vodka - Ajuste de texturas.cmd en la carpeta que contiene vodka-launcher.exe y vodka.exe, o arrastra esa carpeta sobre el archivo CMD.' };" ^
  "if ($env:LARP_PROMOTE_BINDINGS -ne '0') { throw 'No se pudo aplicar el ajuste de texturas.' };" ^
  "$busy=@(Get-Process -Name vodka,vodka-launcher -ErrorAction SilentlyContinue);" ^
  "if ($env:VTF_CHECK) { Write-Output ('Se ha comprobado ' + $launcher + ' | LARP_PROMOTE_BINDINGS=0 | Procesos de Vodka en curso: ' + $busy.Count); exit 0 };" ^
  "if ($busy.Count) { throw 'Guarda la partida, cierra el juego y todas las ventanas del lanzador de Vodka y vuelve a intentarlo.' };" ^
  "Remove-Item Env:VTF_DIR; Start-Process -FilePath $launcher -WorkingDirectory $dir -WindowStyle Normal -ErrorAction Stop" ^
  "} catch { [Console]::Error.WriteLine($_.Exception.Message); exit 1 }"
if errorlevel 1 (
    if not defined VTF_CHECK pause
    exit /b 1
)
exit /b 0
