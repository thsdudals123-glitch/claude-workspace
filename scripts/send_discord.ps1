# send_discord.ps1 — weather.txt 의 마지막 기록을 디스코드 채널로 전송
# 웹후크 주소는 .env 의 DISCORD_WEBHOOK_URL 에서 읽음 (코드에 적지 않음, 화면에 출력하지 않음)
# 실행: powershell -NoProfile -ExecutionPolicy Bypass -File scripts\send_discord.ps1

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$Root    = Split-Path -Parent $PSScriptRoot          # ~/claude-workspace
$EnvFile = Join-Path $Root '.env'
$InFile  = Join-Path $Root 'weather.txt'
$ErrLog  = Join-Path $Root 'weather_error.log'

function Get-EnvValue([string]$name) {
    if (-not (Test-Path $EnvFile)) { throw ".env 파일이 없습니다: $EnvFile" }
    foreach ($line in Get-Content $EnvFile -Encoding UTF8) {
        if ($line -match "^\s*$name\s*=(.*)$") { return $Matches[1].Trim().Trim('"').Trim("'") }
    }
    throw ".env 에 $name 값이 없습니다"
}

function Send-Discord([string]$url, [string]$message) {
    $body  = @{ username = '강남 날씨봇'; content = $message } | ConvertTo-Json -Compress
    $bytes = [Text.Encoding]::UTF8.GetBytes($body)       # 한글 깨짐 방지
    for ($i = 1; $i -le 3; $i++) {
        try {
            Invoke-RestMethod -Uri $url -Method Post -ContentType 'application/json; charset=utf-8' -Body $bytes -TimeoutSec 20 | Out-Null
            return
        } catch { if ($i -eq 3) { throw }; Start-Sleep -Seconds 10 }
    }
}

try {
    $webhook = Get-EnvValue 'DISCORD_WEBHOOK_URL'
    $today   = Get-Date -Format 'yyyy-MM-dd'

    # weather.txt 의 마지막 기록 꺼내기
    $last = $null
    if (Test-Path $InFile) {
        $all    = Get-Content $InFile -Raw -Encoding UTF8
        $blocks = $all -split '(?m)^(?====== )' | Where-Object { $_.Trim() }
        if ($blocks) { $last = @($blocks)[-1].Trim() }
    }

    if ($last -and $last -match "^===== $today") {
        $msg = "🌤️ **오늘의 강남구 날씨**`n" + '```' + "`n$last`n" + '```'
    } else {
        $msg = "⚠️ 오늘($today) 강남구 날씨 수집에 실패했어요. PC의 weather_error.log 를 확인해 주세요."
    }

    Send-Discord $webhook $msg
    Write-Output "디스코드 전송 완료"
}
catch {
    # 오류 메시지에 웹후크 주소가 섞여 있으면 가림
    $err = $_.Exception.Message -replace 'https://\S*webhooks/\S+', 'https://discord.com/api/webhooks/***'
    $msg = "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] 디스코드 전송 실패: $err"
    Add-Content -Path $ErrLog -Value $msg -Encoding UTF8
    Write-Error $msg
    exit 1
}
