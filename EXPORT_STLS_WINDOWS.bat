@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM ============================================================================
REM Parametric Mountain Dulcimer Capo (v11.8.5 Heavy-Duty) — Windows Plate Exporter
REM Compatible with Windows 10/11 & OpenSCAD 2021.01 through Nightly
REM NOTE (SmartScreen): Right-click -> Properties -> Unblock if prompted on first run.
REM ============================================================================

set "SCAD_FILE=applecreek_acd200k_capo_v11_8_5.scad"
set "OUT_DIR=exported_plates"
set "EXT=3mf"
set "PLATES=calibration_kit frame_plate frame_inlays driver_plate driver_inlays print_plate print_plate_inlays pullback_upgrade"

echo ============================================================================
echo  Parametric Mountain Dulcimer Capo (v11.8.5 Heavy-Duty)
echo  Automated OpenSCAD Plate Exporter (Windows 10/11)
echo ============================================================================
echo.

if not exist "%SCAD_FILE%" (
  echo [ERROR] Could not find "%SCAD_FILE%" in "%CD%".
  pause
  exit /b 1
)

set "OPENSCAD_BIN="
for %%P in (
  "openscad.com"
  "openscad.exe"
  "%ProgramFiles%\OpenSCAD\openscad.com"
  "%ProgramFiles%\OpenSCAD\openscad.exe"
  "%ProgramFiles%\OpenSCAD (Nightly)\openscad.com"
  "%ProgramFiles%\OpenSCAD (Nightly)\openscad.exe"
  "%ProgramFiles(x86)%\OpenSCAD\openscad.com"
  "%ProgramFiles(x86)%\OpenSCAD\openscad.exe"
  "%LOCALAPPDATA%\Programs\OpenSCAD\openscad.com"
  "%LOCALAPPDATA%\Programs\OpenSCAD\openscad.exe"
) do (
  if not defined OPENSCAD_BIN (
    if exist "%%~P" (
      set "OPENSCAD_BIN=%%~P"
    ) else (
      where "%%~P" >nul 2>&1 && for /f "delims=" %%W in ('where "%%~P" 2^>nul') do if not defined OPENSCAD_BIN set "OPENSCAD_BIN=%%W"
    )
  )
)

if not defined OPENSCAD_BIN (
  echo [ERROR] OpenSCAD was not found on this PC. Install from https://openscad.org/downloads.html
  pause
  exit /b 1
)

echo [INFO] Using OpenSCAD : "%OPENSCAD_BIN%"
echo [INFO] Source Script  : "%SCAD_FILE%"
echo [INFO] Output Folder  : "%CD%\%OUT_DIR%"
echo [INFO] Export Format  : .%EXT%
echo.

if not exist "%OUT_DIR%" mkdir "%OUT_DIR%"

set /a PASS_CNT=0
set /a FAIL_CNT=0

for %%A in (%PLATES%) do (
  echo [EXPORT] Rendering plate "%%A" ...
  "%OPENSCAD_BIN%" -D "part_select=\"%%A\"" -o "%OUT_DIR%\%%A.%EXT%" "%SCAD_FILE%"
  if errorlevel 1 (
    echo   [FAIL] Plate "%%A" failed!
    set /a FAIL_CNT+=1
  ) else (
    echo   [OK]   Saved "%OUT_DIR%\%%A.%EXT%"
    set /a PASS_CNT+=1
  )
)

echo.
echo ============================================================================
echo  Finished: !PASS_CNT! succeeded, !FAIL_CNT! failed.
echo ============================================================================
pause
if !FAIL_CNT! GTR 0 exit /b 1
exit /b 0
