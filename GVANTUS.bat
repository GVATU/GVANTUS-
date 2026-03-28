@echo off
chcp 65001 >nul
title GVANTUS - Bypass Tool

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo  [!] Requesting administrator rights...
    timeout /t 2 /nobreak >nul
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit
)

color 0a
mode con: cols=70 lines=35

:menu
cls
echo.
powershell -NoProfile -NonInteractive -Command "Write-Host '  ██████╗ ██╗   ██╗ █████╗ ███╗   ██╗████████╗██╗   ██╗███████╗' -ForegroundColor Green"
powershell -NoProfile -NonInteractive -Command "Write-Host '  ██╔════╝ ██║   ██║██╔══██╗████╗  ██║╚══██╔══╝██║   ██║██╔════╝' -ForegroundColor Green"
powershell -NoProfile -NonInteractive -Command "Write-Host '  ██║  ███╗██║   ██║███████║██╔██╗ ██║   ██║   ██║   ██║███████╗' -ForegroundColor Green"
powershell -NoProfile -NonInteractive -Command "Write-Host '  ██║   ██║╚██╗ ██╔╝██╔══██║██║╚██╗██║   ██║   ██║   ██║╚════██║' -ForegroundColor Green"
powershell -NoProfile -NonInteractive -Command "Write-Host '  ╚██████╔╝ ╚████╔╝ ██║  ██║██║ ╚████║   ██║   ╚██████╔╝███████║' -ForegroundColor Green"
powershell -NoProfile -NonInteractive -Command "Write-Host '   ╚═════╝   ╚═══╝  ╚═╝  ╚═╝╚═╝  ╚═══╝   ╚═╝    ╚═════╝ ╚══════╝' -ForegroundColor Green"
echo.
echo  ══════════════════════════════════════════════════════════════════
echo                  Discord ^& YouTube Bypass Tool v2.0
echo  ══════════════════════════════════════════════════════════════════
echo.
echo   [1]  Включить обход
echo   [2]  Выключить обход
echo   [3]  Сбросить сеть
echo   [4]  Статус DNS
echo   [5]  Проверка скорости интернета
echo   [6]  Пинг сайтов
echo   [0]  Exit
echo.
echo  ══════════════════════════════════════════════════════════════════
echo.
set /p choice=  Select action: 

if "%choice%"=="1" goto activate
if "%choice%"=="2" goto deactivate
if "%choice%"=="3" goto reset
if "%choice%"=="4" goto status
if "%choice%"=="5" goto speed
if "%choice%"=="6" goto pingtest
if "%choice%"=="0" goto exit_menu
goto menu

:activate
cls
echo.
echo  [ GVANTUS ] Activating bypass...
echo  ══════════════════════════════════════════════════════════════════
echo.
for /f "skip=3 tokens=4*" %%a in ('netsh interface show interface') do (
    set "iface=%%b"
    netsh interface ip set dns "%%b" static 1.1.1.1 primary >nul 2>&1
    netsh interface ip add dns "%%b" 1.0.0.1 index=2 >nul 2>&1
)
ipconfig /flushdns >nul
echo.
echo  [OK] DNS      -> Cloudflare 1.1.1.1
echo  [OK] Сайты    -> Discord, YouTube, Instagram,
echo                   Twitter/X, Facebook, Twitch,
echo                   Spotify, Reddit, TikTok
echo.
powershell -NoProfile -NonInteractive -Command "Write-Host '  [OK] Обход ВКЛЮЧЁН!' -ForegroundColor Green"
echo.
pause
goto menu

:deactivate
cls
echo.
echo  [ GVANTUS ] Disabling bypass...
echo  ══════════════════════════════════════════════════════════════════
for /f "skip=3 tokens=4*" %%a in ('netsh interface show interface') do (
    netsh interface ip set dns "%%b" dhcp >nul 2>&1
)
ipconfig /flushdns >nul
echo.
powershell -NoProfile -NonInteractive -Command "Write-Host '  [OK] DNS возвращён к настройкам провайдера' -ForegroundColor Yellow"
echo.
pause
goto menu

:reset
cls
echo.
echo  [ GVANTUS ] Resetting network...
echo  ══════════════════════════════════════════════════════════════════
ipconfig /flushdns >nul
netsh winsock reset >nul
netsh int ip reset >nul
nbtstat -R >nul 2>&1
echo.
powershell -NoProfile -NonInteractive -Command "Write-Host '  [OK] Сеть сброшена. Рекомендуется перезагрузка.' -ForegroundColor Yellow"
echo.
pause
goto menu

:status
cls
echo.
echo  [ GVANTUS ] DNS Status
echo  ══════════════════════════════════════════════════════════════════
echo.
echo  Текущие DNS серверы:
echo  ──────────────────────────────────────────────────────────────────
for /f "tokens=3" %%a in ('netsh interface ip show dns ^| findstr /r "[0-9][0-9]*\.[0-9]"') do (
    echo    DNS: %%a
)
echo.
echo  Проверка известных DNS:
echo  ──────────────────────────────────────────────────────────────────
echo.
netsh interface ip show dns | findstr "1.1.1.1" >nul 2>&1
if %errorLevel%==0 (
    powershell -NoProfile -NonInteractive -Command "Write-Host '  [*] Cloudflare DNS  (1.1.1.1)  -- АКТИВЕН' -ForegroundColor Green"
) else (
    echo   [ ] Cloudflare DNS  ^(1.1.1.1^)  -- не используется
)
netsh interface ip show dns | findstr "8.8.8.8" >nul 2>&1
if %errorLevel%==0 (
    powershell -NoProfile -NonInteractive -Command "Write-Host '  [*] Google DNS      (8.8.8.8)  -- АКТИВЕН' -ForegroundColor Green"
) else (
    echo   [ ] Google DNS      ^(8.8.8.8^)  -- не используется
)
netsh interface ip show dns | findstr "DHCP" >nul 2>&1
if %errorLevel%==0 (
    powershell -NoProfile -NonInteractive -Command "Write-Host '  [*] Провайдер DNS   (DHCP)     -- АКТИВЕН' -ForegroundColor Yellow"
) else (
    echo   [ ] Провайдер DNS   ^(DHCP^)     -- не используется
)
echo.
echo  Статус обхода:
echo  ──────────────────────────────────────────────────────────────────
echo.
netsh interface ip show dns | findstr "1.1.1.1" >nul 2>&1
if %errorLevel%==0 (
    powershell -NoProfile -NonInteractive -Command "Write-Host '  [OK] Обход ВКЛЮЧЁН  -- сайты разблокированы' -ForegroundColor Green"
) else (
    powershell -NoProfile -NonInteractive -Command "Write-Host '  [!!] Обход ВЫКЛЮЧЕН -- используется DNS провайдера' -ForegroundColor Red"
)
echo.
echo  ══════════════════════════════════════════════════════════════════
echo.
pause
goto menu

:speed
cls
echo.
echo  [ GVANTUS ] Проверка скорости интернета
echo  ══════════════════════════════════════════════════════════════════
echo.
echo  Измеряем скорость... подождите ~10 сек...
echo  ──────────────────────────────────────────────────────────────────
echo.
powershell -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command ^
    "$servers = @(" ^
    "  'http://speedtest.selectel.ru/10MB'," ^
    "  'http://speedtest.selectel.ru/1MB'," ^
    "  'https://storage.yandexcloud.net/s3-speedtest/upload-10mb'" ^
    ");" ^
    "$success = $false;" ^
    "foreach ($url in $servers) {" ^
    "  try {" ^
    "    Write-Host ('  Сервер: ' + $url) -ForegroundColor DarkGray;" ^
    "    $req = [System.Net.HttpWebRequest]::Create($url);" ^
    "    $req.Timeout = 5000;" ^
    "    $req.UserAgent = 'Mozilla/5.0';" ^
    "    $resp = $req.GetResponse();" ^
    "    $stream = $resp.GetResponseStream();" ^
    "    $buf = New-Object byte[] 65536;" ^
    "    $total = 0;" ^
    "    $start = Get-Date;" ^
    "    $deadline = $start.AddSeconds(8);" ^
    "    while ((Get-Date) -lt $deadline) {" ^
    "      $read = $stream.Read($buf, 0, $buf.Length);" ^
    "      if ($read -le 0) { break };" ^
    "      $total += $read" ^
    "    };" ^
    "    $stream.Close();" ^
    "    $elapsed = ((Get-Date) - $start).TotalSeconds;" ^
    "    if ($total -gt 10000 -and $elapsed -gt 0) {" ^
    "      $speed = [math]::Round(($total / 1MB) / $elapsed, 2);" ^
    "      $bits = [math]::Round($speed * 8, 1);" ^
    "      Write-Host '';" ^
    "      Write-Host ('  Скорость : ' + $speed + ' MB/s  (' + $bits + ' Mbit/s)') -ForegroundColor Cyan;" ^
    "      Write-Host ('  Получено : ' + [math]::Round($total/1KB) + ' KB за ' + [math]::Round($elapsed,1) + ' сек') -ForegroundColor Cyan;" ^
    "      if ($speed -gt 10) { Write-Host '  Оценка   : Отличная скорость!' -ForegroundColor Green }" ^
    "      elseif ($speed -gt 5) { Write-Host '  Оценка   : Хорошая скорость' -ForegroundColor Green }" ^
    "      elseif ($speed -gt 1) { Write-Host '  Оценка   : Нормальная скорость' -ForegroundColor Yellow }" ^
    "      else { Write-Host '  Оценка   : Медленное соединение' -ForegroundColor Red };" ^
    "      $success = $true;" ^
    "      break" ^
    "    }" ^
    "  } catch { continue }" ^
    "};" ^
    "if (-not $success) { Write-Host '  [!] Не удалось измерить скорость.' -ForegroundColor Red }"
echo.
echo  ══════════════════════════════════════════════════════════════════
echo.
pause
goto menu

:pingtest
cls
echo.
echo  [ GVANTUS ] Пинг сайтов
echo  ══════════════════════════════════════════════════════════════════
echo.
powershell -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command ^
    "$sites = @(" ^
    "  @{n='Discord      ';h='discord.com'}," ^
    "  @{n='YouTube      ';h='youtube.com'}," ^
    "  @{n='Instagram    ';h='instagram.com'}," ^
    "  @{n='Twitter/X    ';h='twitter.com'}," ^
    "  @{n='Facebook     ';h='facebook.com'}," ^
    "  @{n='Twitch       ';h='twitch.tv'}," ^
    "  @{n='Spotify      ';h='spotify.com'}," ^
    "  @{n='Reddit       ';h='reddit.com'}," ^
    "  @{n='TikTok       ';h='tiktok.com'}," ^
    "  @{n='Google       ';h='google.com'}" ^
    ");" ^
    "foreach ($s in $sites) {" ^
    "  $r = Test-Connection -ComputerName $s.h -Count 1 -ErrorAction SilentlyContinue;" ^
    "  if ($r) {" ^
    "    $ms = $r.ResponseTime;" ^
    "    $c = if ($ms -lt 80) {'Green'} elseif ($ms -lt 150) {'Yellow'} else {'Red'};" ^
    "    Write-Host ('  [OK] ' + $s.n + '  ' + $ms + ' ms') -ForegroundColor $c" ^
    "  } else {" ^
    "    Write-Host ('  [!!] ' + $s.n + '  НЕДОСТУПЕН') -ForegroundColor Red" ^
    "  }" ^
    "}"
echo.
echo  ══════════════════════════════════════════════════════════════════
echo.
pause
goto menu

:exit_menu
cls
echo.
powershell -NoProfile -NonInteractive -Command "Write-Host '  [ GVANTUS ] Goodbye!' -ForegroundColor Green"
echo.
timeout /t 2 /nobreak >nul
exit