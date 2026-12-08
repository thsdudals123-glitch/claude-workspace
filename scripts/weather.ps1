# weather.ps1 — 서울 강남구 날씨·미세먼지를 weather.txt 에 추가 저장
# 데이터: Open-Meteo (https://open-meteo.com) — API 키 불필요
# 실행: powershell -NoProfile -ExecutionPolicy Bypass -File scripts\weather.ps1

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# ---- 설정 ----
$Place   = '서울 강남구'
$Lat     = 37.5172
$Lon     = 127.0473
$Root    = Split-Path -Parent $PSScriptRoot          # ~/claude-workspace
$OutFile = Join-Path $Root 'weather.txt'
$ErrLog  = Join-Path $Root 'weather_error.log'

# ---- 도우미 함수 ----
function Get-WeatherText([int]$code) {
    switch ($code) {
        0 {'맑음'} 1 {'대체로 맑음'} 2 {'구름 조금'} 3 {'흐림'}
        {$_ -in 45,48} {'안개'}
        {$_ -in 51,53,55} {'이슬비'}
        {$_ -in 56,57} {'어는 이슬비'}
        {$_ -in 61,63,65} {'비'}
        {$_ -in 66,67} {'어는 비'}
        {$_ -in 71,73,75} {'눈'}
        77 {'싸락눈'}
        {$_ -in 80,81,82} {'소나기'}
        {$_ -in 85,86} {'소낙눈'}
        95 {'뇌우'}
        {$_ -in 96,99} {'우박 동반 뇌우'}
        default {"알 수 없음($code)"}
    }
}

# 환경부 기준 (㎍/㎥)
function Get-Pm10Grade([double]$v) {
    if ($v -le 30) {'좋음'} elseif ($v -le 80) {'보통'} elseif ($v -le 150) {'나쁨'} else {'매우나쁨'}
}
function Get-Pm25Grade([double]$v) {
    if ($v -le 15) {'좋음'} elseif ($v -le 35) {'보통'} elseif ($v -le 75) {'나쁨'} else {'매우나쁨'}
}

# 네트워크가 잠깐 끊겨도 3번까지 재시도
function Invoke-WithRetry([string]$url) {
    for ($i = 1; $i -le 3; $i++) {
        try { return Invoke-RestMethod -Uri $url -TimeoutSec 20 }
        catch { if ($i -eq 3) { throw }; Start-Sleep -Seconds 10 }
    }
}

# ---- 실행 ----
try {
    $wUrl = "https://api.open-meteo.com/v1/forecast?latitude=$Lat&longitude=$Lon" +
            "&current=temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,wind_speed_10m" +
            "&daily=temperature_2m_max,temperature_2m_min,precipitation_probability_max" +
            "&timezone=Asia%2FSeoul&forecast_days=1"
    $aUrl = "https://air-quality-api.open-meteo.com/v1/air-quality?latitude=$Lat&longitude=$Lon" +
            "&current=pm10,pm2_5&timezone=Asia%2FSeoul"

    $w = Invoke-WithRetry $wUrl
    $a = Invoke-WithRetry $aUrl

    $c = $w.current; $d = $w.daily
    $now = (Get-Date).ToString('yyyy-MM-dd (ddd) HH:mm', [Globalization.CultureInfo]'ko-KR')

    $text = @"
===== $now · $Place =====
날씨: $(Get-WeatherText $c.weather_code) | 현재 $($c.temperature_2m)°C (체감 $($c.apparent_temperature)°C)
최고/최저: $($d.temperature_2m_max[0])°C / $($d.temperature_2m_min[0])°C | 강수확률 $($d.precipitation_probability_max[0])%
습도 $($c.relative_humidity_2m)% | 풍속 $($c.wind_speed_10m) km/h
미세먼지(PM10): $($a.current.pm10) ㎍/㎥ ($(Get-Pm10Grade $a.current.pm10))
초미세먼지(PM2.5): $($a.current.pm2_5) ㎍/㎥ ($(Get-Pm25Grade $a.current.pm2_5))

"@
    Add-Content -Path $OutFile -Value $text -Encoding UTF8
    Write-Output "저장 완료: $OutFile"
}
catch {
    $msg = "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] 실패: $($_.Exception.Message)"
    Add-Content -Path $ErrLog -Value $msg -Encoding UTF8
    Write-Error $msg
    exit 1
}
