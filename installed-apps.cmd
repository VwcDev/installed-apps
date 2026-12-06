@echo off
setlocal

:: installed-apps.cmd [--csv] [--winget]
:: Lists every installed program (64-bit, 32-bit and per-user) with
:: version, publisher and install date. Run it before a reinstall, or
:: to see what crept onto a machine.
::
::   installed-apps
::   installed-apps --csv       also writes apps-<PC name>.csv
::   installed-apps --winget    also writes winget-<PC name>.json
::                              reinstall later with: winget import <file>

set "CSV="
set "WG="
for %%a in (%*) do (
    if /i "%%~a"=="--csv" set "CSV=%~dp0apps-%COMPUTERNAME%.csv"
    if /i "%%~a"=="--winget" set "WG=%~dp0winget-%COMPUTERNAME%.json"
)

powershell -NoProfile -Command ^
  "$keys = 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*','HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*';" ^
  "$apps = Get-ItemProperty $keys -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -and -not $_.SystemComponent -and -not $_.ParentKeyName } |" ^
  "  Select-Object @{n='Name';e={$_.DisplayName.Trim()}}, @{n='Version';e={$_.DisplayVersion}}, Publisher, @{n='Installed';e={ if ($_.InstallDate -match '^\d{8}$') { $_.InstallDate.Insert(6,'-').Insert(4,'-') } }} |" ^
  "  Sort-Object Name -Unique;" ^
  "$apps | Format-Table -AutoSize | Out-String -Width 220 | Write-Host;" ^
  "Write-Host ('  {0} programs' -f @($apps).Count);" ^
  "if ($env:CSV) { $apps | Export-Csv $env:CSV -NoTypeInformation -Encoding UTF8; Write-Host ('  saved ' + $env:CSV) }"

if not defined WG exit /b 0
where winget >nul 2>&1 || (
    echo   winget not found - skipping the export
    exit /b 0
)
winget export -o "%WG%" --accept-source-agreements >nul 2>&1
if exist "%WG%" (echo   winget list: %WG%) else echo   winget export failed
exit /b 0
