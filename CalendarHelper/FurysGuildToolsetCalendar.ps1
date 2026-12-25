# Fury's Guild Toolset - Calendar helper (Windows)
#
# Reads each guild's sesh calendar link from Fury's Guild Toolset's saved settings, downloads the
# sesh calendar feed (an .ics file) and writes the events into
#   Documents\Elder Scrolls Online\live\AddOns\FurysGuildToolset\Data\Calendar.lua
# The game reads that file at login and at /reloadui; the Calendar tab shows the events.
#
# It only reads sesh and writes that one file on this PC. It never touches the game, your guild,
# or any other file. Your sesh link stays on this PC.
#
#   FurysGuildToolsetCalendar.ps1             read sesh now and show what it found (the .cmd runs this)
#   FurysGuildToolsetCalendar.ps1 -Quiet      the same with no window (the 15 minute task runs this)
#   FurysGuildToolsetCalendar.ps1 -Install    run by itself every 15 minutes and at Windows sign-in
#   FurysGuildToolsetCalendar.ps1 -Uninstall  stop running by itself
#   FurysGuildToolsetCalendar.ps1 -SignIn     save your sesh sign-in so sign-ups come along (renew weekly)
#   FurysGuildToolsetCalendar.ps1 -SignOut    forget the sesh sign-in
#   -Live <folder>                            another game folder (default Documents\Elder Scrolls Online\live)

param(
    [switch]$Quiet,
    [switch]$Install,
    [switch]$Uninstall,
    [switch]$SignIn,
    [switch]$SignOut,
    [string]$Live
)

$ErrorActionPreference = 'Stop'
$HelperVersion = '1.1.3'
$TaskName = "Fury's Guild Toolset Calendar"
$PastDays = 7          # events kept from this many days ago
$AheadDays = 62        # ... to this many days ahead
$MaxEvents = 400       # per guild
$MaxDesc = 600         # characters of description kept
$LuaPiece = 100        # characters of text per line in Calendar.lua (1.1.3)
$LuaWidth = 140        # widest line Calendar.lua may have
$SignUpPastDays = 1    # sign-ups are read for events from yesterday ...
$SignUpAheadDays = 14  # ... to two weeks ahead
$SignUpEveryMinutes = 60   # 1.1.2 (Q216): sign-ups are asked for once an hour ...
$SignUpSoonHours = 24      # ... and on every run for events that start within a day

# ---------------------------------------------------------------------------------------------
# Where things are
# ---------------------------------------------------------------------------------------------
if (-not $Live) { $Live = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Elder Scrolls Online\live' }
$SavedVars = Join-Path $Live 'SavedVariables\FurysGuildToolset.lua'
$AddonDir = Join-Path $Live 'AddOns\FurysGuildToolset'
$OutFile = Join-Path $AddonDir 'Data\Calendar.lua'
$StateDir = Join-Path $env:LOCALAPPDATA "Fury's Guild Toolset Calendar"
$LogFile = Join-Path $StateDir 'helper.log'
New-Item -ItemType Directory -Force -Path (Join-Path $StateDir 'cache') | Out-Null

function Say([string]$text) {
    if (-not $Quiet) { Write-Host $text }
    try {
        if ((Test-Path $LogFile) -and (Get-Item $LogFile).Length -gt 200KB) { Remove-Item $LogFile -Force }
        Add-Content -Path $LogFile -Value ("{0}  {1}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $text) -Encoding UTF8
    } catch { }
}

# ---------------------------------------------------------------------------------------------
# Run by itself (Task Scheduler, this Windows user only, no admin needed)
# ---------------------------------------------------------------------------------------------
# ---------------------------------------------------------------------------------------------
# sesh sign-in (Albert 2026-12-23, Q213/Q214): sign-ups aren't in the calendar feed. The sesh
# website reads them with your sesh login, a Discord sign-in that lasts 7 days. You copy it once a
# week from the sesh website; it is kept scrambled with Windows' own protection (DPAPI), so only
# your Windows user on this PC can read it. Not an official sesh API: it can stop working.
# ---------------------------------------------------------------------------------------------
$SignInFile = Join-Path $StateDir 'sesh-signin.dat'
$Snippet = "copy(JSON.stringify({t:localStorage.token_type,a:localStorage.access_token,s:location.pathname.split('/')[2]}))"

function Save-SignIn($obj) {
    $json = $obj | ConvertTo-Json -Compress
    if ($IsWindows -eq $false) { $text = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($json)) }   # test runs off Windows only
    else { $text = ConvertTo-SecureString $json -AsPlainText -Force | ConvertFrom-SecureString }
    Set-Content -Path $SignInFile -Value $text -Encoding ASCII
}
function Read-SignIn {
    if (-not (Test-Path $SignInFile)) { return $null }
    try {
        $text = (Get-Content -Path $SignInFile -Raw).Trim()
        if ($IsWindows -eq $false) { $json = [Text.Encoding]::UTF8.GetString([Convert]::FromBase64String($text)) }
        else {
            $secure = ConvertTo-SecureString $text
            $ptr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
            try { $json = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($ptr) } finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($ptr) }
        }
        return ($json | ConvertFrom-Json)
    } catch { return $null }
}

# When the sesh sign-in runs out: Discord tells its own sign-ins' end date. Asked once per sign-in.
$DiscordBase = 'https://discord.com'
function Get-SignInExpiry($login) {
    try {
        $client = New-Object System.Net.WebClient
        $client.Headers.Add('User-Agent', "FurysGuildToolsetCalendar/$HelperVersion")
        $client.Headers.Add('Authorization', "$($login.t) $($login.a)")
        $info = $client.DownloadString("$DiscordBase/api/oauth2/@me") | ConvertFrom-Json
        if ($info.expires) { return ([datetimeoffset]::Parse("$($info.expires)")).UtcDateTime }
    } catch { }
    return $null
}

# Albert 2026-12-23: the helper reminds you when the sesh sign-in is about to run out or has. A Windows
# notification (no window pops over the game), at most once a day for each state.
$NotifyFile = Join-Path $StateDir 'reminded.txt'
function Show-Reminder([string]$state, [string]$text) {
    $key = "$state " + (Get-Date -Format 'yyyy-MM-dd')
    if ((Test-Path $NotifyFile) -and ((Get-Content $NotifyFile -Raw).Trim() -eq $key)) { return }
    Set-Content -Path $NotifyFile -Value $key -Encoding ASCII
    Say $text
    if ($IsWindows -eq $false) { return }
    try {
        [void][Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime]
        [void][Windows.Data.Xml.Dom.XmlDocument, Windows.Data.Xml.Dom.XmlDocument, ContentType = WindowsRuntime]
        $esc = [Security.SecurityElement]::Escape($text)
        $xml = New-Object Windows.Data.Xml.Dom.XmlDocument
        $xml.LoadXml("<toast><visual><binding template='ToastGeneric'><text>Fury's Guild Toolset calendar</text><text>$esc</text></binding></visual></toast>")
        $appId = '{1AC14E77-02E7-4E5D-B744-2EB1AE5198B7}\WindowsPowerShell\v1.0\powershell.exe'
        [Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier($appId).Show((New-Object Windows.UI.Notifications.ToastNotification $xml))
    } catch { }
}

# Albert 2026-12-23 (Q215): the helper opens its own small Microsoft Edge window on the sesh
# dashboard. You log in with Discord there and click your server; the helper reads the sign-in from
# that window by itself (Edge's remote control, listening on this PC only). The window uses its own
# Edge profile in the helper's folder, so it remembers your Discord login for next week.
function Find-Browser {
    $roots = @(${env:ProgramFiles(x86)}, $env:ProgramFiles, $env:LOCALAPPDATA) | Where-Object { $_ }
    foreach ($r in $roots) {
        foreach ($rel in @('Microsoft\Edge\Application\msedge.exe', 'Google\Chrome\Application\chrome.exe')) {
            $path = Join-Path $r $rel
            if (Test-Path $path) { return $path }
        }
    }
    return $null
}

function Invoke-Cdp([string]$wsUrl, [string]$method, $params) {
    $ws = New-Object System.Net.WebSockets.ClientWebSocket
    $cts = New-Object System.Threading.CancellationTokenSource 10000
    try {
        $ws.ConnectAsync([Uri]$wsUrl, $cts.Token).Wait()
        $msg = @{ id = 1; method = $method; params = $params } | ConvertTo-Json -Compress -Depth 5
        $bytes = [Text.Encoding]::UTF8.GetBytes($msg)
        $ws.SendAsync((New-Object ArraySegment[byte] -ArgumentList @(, $bytes)), [System.Net.WebSockets.WebSocketMessageType]::Text, $true, $cts.Token).Wait()
        if ($method -eq 'Browser.close') { return $null }
        $buffer = New-Object byte[] 65536
        $sb = New-Object System.Text.StringBuilder
        while ($true) {
            $seg = New-Object ArraySegment[byte] -ArgumentList @(, $buffer)
            $res = $ws.ReceiveAsync($seg, $cts.Token).Result
            [void]$sb.Append([Text.Encoding]::UTF8.GetString($buffer, 0, $res.Count))
            if ($res.EndOfMessage) {
                $answer = $sb.ToString() | ConvertFrom-Json
                if ($answer.id -eq 1) { return $answer }
                [void]$sb.Clear()
            }
        }
    } finally { $ws.Dispose() }
}

function Get-SignInFromWindow {
    $browser = Find-Browser
    if (-not $browser) { return $null }
    $listener = New-Object System.Net.Sockets.TcpListener ([Net.IPAddress]::Loopback), 0
    $listener.Start(); $port = $listener.LocalEndpoint.Port; $listener.Stop()
    $profileDir = Join-Path $StateDir 'browser'
    $start = 'https://sesh.fyi/dashboard'
    $browserArgs = @("--remote-debugging-port=$port", "--remote-debugging-address=127.0.0.1", "--user-data-dir=`"$profileDir`"",
        '--no-first-run', '--no-default-browser-check', '--window-size=560,780', "--app=$start")
    $proc = Start-Process -FilePath $browser -ArgumentList $browserArgs -PassThru
    Write-Host ""
    Write-Host "A sesh window opened. Log in with Discord (click Authorize), then click your guild's server."
    Write-Host "The helper picks up the sign-in by itself and closes the window. (Waiting up to 5 minutes.)"
    $client = New-Object System.Net.WebClient
    $deadline = (Get-Date).AddMinutes(5)
    $found = $null
    # 1.1.1: only the sesh dashboard itself is read (any site's /dashboard page matched before).
    $dashboard = '^https://sesh\.fyi/dashboard'
    $answered = $false
    while ((Get-Date) -lt $deadline -and -not $found) {
        Start-Sleep -Seconds 2
        try { $targets = $client.DownloadString("http://127.0.0.1:$port/json") | ConvertFrom-Json; $answered = $true }
        catch {
            # 1.1.1: the window was closed by hand: stop waiting (it waited out the 5 minutes before).
            if ($answered) { break }
            continue
        }
        foreach ($t in @($targets)) {
            if ($t.type -ne 'page' -or "$($t.url)" -notmatch $dashboard) { continue }
            try {
                $expr = "JSON.stringify({t:localStorage.token_type||'',a:localStorage.access_token||'',s:location.pathname.split('/')[2]||''})"
                $answer = Invoke-Cdp $t.webSocketDebuggerUrl 'Runtime.evaluate' @{ expression = $expr; returnByValue = $true }
                $got = $answer.result.result.value | ConvertFrom-Json
                if ($got.a -and $got.t -and "$($got.s)" -match '^\d{15,22}$') { $found = $got; break }
            } catch { }
        }
    }
    try {
        $version = $client.DownloadString("http://127.0.0.1:$port/json/version") | ConvertFrom-Json
        [void](Invoke-Cdp $version.webSocketDebuggerUrl 'Browser.close' @{})
    } catch { }
    return $found
}

if ($SignOut) {
    Remove-Item $SignInFile -Force -ErrorAction SilentlyContinue
    # 1.1.1: the sign-in window's own browser profile goes too (it held your Discord login).
    Remove-Item (Join-Path $StateDir 'browser') -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item (Join-Path $StateDir 'signups.json') -Force -ErrorAction SilentlyContinue
    Say "Forgot the sesh sign-in and the sign-in window's Discord login. Sign-ups are no longer read."
    exit 0
}
if ($SignIn) {
    $raw = ''
    $fromWindow = Get-SignInFromWindow
    if ($fromWindow) { $raw = ($fromWindow | ConvertTo-Json -Compress) }
    else {
        Write-Host ""
        Write-Host "The sign-in window didn't work, so here is the manual way. It lasts 7 days, then do this again."
        Write-Host ""
        Write-Host "  1. In your web browser, open https://sesh.fyi/dashboard, sign in, and click your server."
        $copied = $false
        try { Set-Clipboard -Value $Snippet; $copied = $true } catch { }
        Write-Host "  2. Press F12, click Console (the line with > at the bottom), paste this line with Ctrl+V, then press Enter"
        Write-Host "     (Chrome/Edge may ask you to type 'allow pasting' first):"
        Write-Host ""
        Write-Host "     $Snippet"
        if ($copied) { Write-Host "     (It is already copied for you: just paste it.)" }
        Write-Host ""
        Write-Host "  3. That copied your sign-in (the console shows 'undefined': that's normal)."
        Write-Host "     Come back here and press Enter: the helper reads it from the clipboard itself."
        Write-Host "     It stays on this PC, scrambled so only your Windows user can read it. Never share it."
        Write-Host ""
        $raw = ''
        for ($try = 0; $try -lt 3; $try++) {
            [void](Read-Host "Press Enter when you've done step 2")
            $raw = ''
            try { $raw = "$(Get-Clipboard -Raw)".Trim() } catch { }
            if ($raw -eq $Snippet) { Write-Host "The clipboard still holds the line itself: run it in the sesh page's Console first (step 2)."; continue }
            if ($raw -match '\{[^{}]*"a"\s*:') { break }
            Write-Host "The clipboard doesn't hold a sesh sign-in yet. You can also paste it here instead (right-click), then press Enter."
            $typed = Read-Host "Sign-in"
            if ($typed) { $raw = $typed.Trim(); break }
        }
    }
    # Take the first {...} only: a right-click paste in Windows Terminal can paste it twice.
    $first = [regex]::Match("$raw", '\{[^{}]*\}')
    if ($first.Success) { $raw = $first.Value }
    try { $got = $raw | ConvertFrom-Json } catch { $got = $null }
    if (-not $got -or -not $got.a -or -not $got.t -or "$($got.s)" -notmatch '^\d{15,22}$') {
        Write-Host "That isn't it. Make sure the page was your server's sesh dashboard (the address has a long number), then try again."
        exit 4
    }
    $old = Read-SignIn
    $servers = @("$($got.s)")
    if ($old -and $old.servers) { foreach ($x in $old.servers) { if ($servers -notcontains "$x") { $servers += "$x" } } }
    $newLogin = [pscustomobject]@{ t = "$($got.t)"; a = "$($got.a)"; servers = $servers; saved = (Get-Date).ToUniversalTime().ToString('o'); expires = '' }
    $exp = Get-SignInExpiry $newLogin
    if ($exp) { $newLogin.expires = $exp.ToString('o') }
    Save-SignIn $newLogin
    Remove-Item $NotifyFile -Force -ErrorAction SilentlyContinue
    if ($exp) { Write-Host ("The sesh sign-in lasts until {0}. The helper reminds you a day before." -f $exp.ToLocalTime().ToString('ddd MMM d, h:mm tt')) }
    Say "Saved the sesh sign-in. Sign-ups are read from the next run on."
    exit 0
}

if ($Uninstall) {
    Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false -ErrorAction SilentlyContinue
    Say "Stopped: the Calendar helper no longer runs by itself."
    exit 0
}
if ($Install) {
    # A tiny .vbs starts PowerShell with no window at all, so nothing flashes over the game.
    $vbs = Join-Path $StateDir 'run-hidden.vbs'
    $ps1 = $MyInvocation.MyCommand.Path
    $cmdLine = 'powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File ""' + $ps1 + '"" -Quiet'
    if ($PSBoundParameters.ContainsKey('Live')) { $cmdLine += ' -Live ""' + $Live + '""' }
    Set-Content -Path $vbs -Encoding ASCII -Value ('CreateObject("WScript.Shell").Run "' + $cmdLine + '", 0, False')
    $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $vbs + '"')
    $every = New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(1) -RepetitionInterval (New-TimeSpan -Minutes 15)
    $logon = New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME
    $settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries `
        -ExecutionTimeLimit (New-TimeSpan -Minutes 5) -MultipleInstances IgnoreNew
    $principal = New-ScheduledTaskPrincipal -UserId $env:USERNAME -LogonType Interactive -RunLevel Limited
    Register-ScheduledTask -TaskName $TaskName -Action $action -Trigger @($every, $logon) -Settings $settings `
        -Principal $principal -Description "Reads your guilds' sesh calendars for Fury's Guild Toolset every 15 minutes." -Force | Out-Null
    Say "Set up: the Calendar helper now runs by itself every 15 minutes and when you sign in to Windows."
    exit 0
}

# ---------------------------------------------------------------------------------------------
# The sesh links, from the addon's saved settings: modules.calendar.seshLinks = { [guildId] = "link" }
# (one block per account and megaserver; the first link found for a guild id wins)
# ---------------------------------------------------------------------------------------------
if (-not (Test-Path $AddonDir)) { Say "Fury's Guild Toolset isn't in $AddonDir. Install it first."; exit 2 }
if (-not (Test-Path $SavedVars)) { Say "No saved settings yet. Start the game once with Fury's Guild Toolset, set your Sesh link on the Calendar tab, then log out or /reloadui."; exit 2 }
$svText = [System.IO.File]::ReadAllText($SavedVars, [System.Text.Encoding]::UTF8)
$links = [ordered]@{}
foreach ($block in [regex]::Matches($svText, '\["seshLinks"\]\s*=\s*\{([^{}]*)\}')) {
    foreach ($m in [regex]::Matches($block.Groups[1].Value, '\[(\d+)\]\s*=\s*"((?:[^"\\]|\\.)*)"')) {
        $id = [long]$m.Groups[1].Value
        $url = $m.Groups[2].Value -replace '\\(.)', '$1'
        $url = $url -replace '^webcal://', 'https://'
        if ($url -match '^https?://' -and -not $links.Contains($id)) { $links[$id] = $url }
    }
}
if ($links.Count -eq 0) {
    Say "No Sesh link found. In game: Guild Toolset window > Calendar tab > Sesh link..., paste the link from /link in Discord, then /reloadui or log out."
    exit 3
}

# ---------------------------------------------------------------------------------------------
# Reading the feed (.ics)
# ---------------------------------------------------------------------------------------------
$Utc = [System.TimeZoneInfo]::Utc
$LocalTz = [System.TimeZoneInfo]::Local
# IANA names (what calendar feeds use) to Windows names, for Windows PowerShell 5.1.
$IanaToWindows = @{
    'America/New_York' = 'Eastern Standard Time'; 'America/Detroit' = 'Eastern Standard Time'; 'America/Toronto' = 'Eastern Standard Time'
    'America/Chicago' = 'Central Standard Time'; 'America/Winnipeg' = 'Central Standard Time'
    'America/Denver' = 'Mountain Standard Time'; 'America/Edmonton' = 'Mountain Standard Time'; 'America/Phoenix' = 'US Mountain Standard Time'
    'America/Los_Angeles' = 'Pacific Standard Time'; 'America/Vancouver' = 'Pacific Standard Time'
    'America/Anchorage' = 'Alaskan Standard Time'; 'Pacific/Honolulu' = 'Hawaiian Standard Time'
    'Europe/London' = 'GMT Standard Time'; 'Europe/Dublin' = 'GMT Standard Time'; 'Europe/Lisbon' = 'GMT Standard Time'
    'Europe/Berlin' = 'W. Europe Standard Time'; 'Europe/Amsterdam' = 'W. Europe Standard Time'; 'Europe/Vienna' = 'W. Europe Standard Time'
    'Europe/Rome' = 'W. Europe Standard Time'; 'Europe/Stockholm' = 'W. Europe Standard Time'; 'Europe/Zurich' = 'W. Europe Standard Time'
    'Europe/Paris' = 'Romance Standard Time'; 'Europe/Brussels' = 'Romance Standard Time'; 'Europe/Madrid' = 'Romance Standard Time'
    'Europe/Copenhagen' = 'Romance Standard Time'; 'Europe/Warsaw' = 'Central European Standard Time'; 'Europe/Prague' = 'Central Europe Standard Time'
    'Europe/Helsinki' = 'FLE Standard Time'; 'Europe/Kiev' = 'FLE Standard Time'; 'Europe/Kyiv' = 'FLE Standard Time'
    'Europe/Athens' = 'GTB Standard Time'; 'Europe/Moscow' = 'Russian Standard Time'
    'Australia/Sydney' = 'AUS Eastern Standard Time'; 'Australia/Melbourne' = 'AUS Eastern Standard Time'
    'Australia/Brisbane' = 'E. Australia Standard Time'; 'Australia/Perth' = 'W. Australia Standard Time'
    'Pacific/Auckland' = 'New Zealand Standard Time'; 'Asia/Tokyo' = 'Tokyo Standard Time'; 'Asia/Shanghai' = 'China Standard Time'
    'UTC' = 'UTC'; 'Etc/UTC' = 'UTC'; 'GMT' = 'UTC'
}
function Get-Zone([string]$tzid) {
    if (-not $tzid) { return $LocalTz }
    $tzid = $tzid.Trim('"')
    foreach ($name in @($tzid, $IanaToWindows[$tzid])) {
        if ($name) { try { return [System.TimeZoneInfo]::FindSystemTimeZoneById($name) } catch { } }
    }
    return $LocalTz
}

# One ICS date/time -> @{ Utc = [datetime] (UTC); Zone = TimeZoneInfo; AllDay = bool; Wall = [datetime] (in Zone) }
function Read-IcsTime([string]$value, [hashtable]$params) {
    $value = $value.Trim()
    if ($params['VALUE'] -eq 'DATE' -or $value -match '^\d{8}$') {
        $d = [datetime]::ParseExact($value.Substring(0, 8), 'yyyyMMdd', $null)
        $wall = [datetime]::SpecifyKind($d, 'Unspecified')
        return @{ Utc = [System.TimeZoneInfo]::ConvertTimeToUtc($wall, $LocalTz); Zone = $LocalTz; AllDay = $true; Wall = $wall }
    }
    if ($value.EndsWith('Z')) {
        $u = [datetime]::ParseExact($value.TrimEnd('Z'), 'yyyyMMddTHHmmss', $null)
        $u = [datetime]::SpecifyKind($u, 'Utc')
        # Repeats of a UTC start are counted on the local clock, the way sesh shows them.
        return @{ Utc = $u; Zone = $LocalTz; AllDay = $false; Wall = [System.TimeZoneInfo]::ConvertTimeFromUtc($u, $LocalTz) }
    }
    $zone = Get-Zone $params['TZID']
    $wall = [datetime]::SpecifyKind([datetime]::ParseExact($value, 'yyyyMMddTHHmmss', $null), 'Unspecified')
    return @{ Utc = [System.TimeZoneInfo]::ConvertTimeToUtc($wall, $zone); Zone = $zone; AllDay = $false; Wall = $wall }
}

function Unescape-Ics([string]$text) {
    return ($text -replace '\\[nN]', "`n" -replace '\\,', ',' -replace '\\;', ';' -replace '\\\\', '\')
}

# The feed as a list of events: hashtables of property -> @{ Value; Params }.
function Read-Ics([string]$ics) {
    $unfolded = $ics -replace "`r`n", "`n" -replace "`n[ `t]", ''
    $events = New-Object System.Collections.ArrayList
    $cur = $null
    foreach ($line in $unfolded -split "`n") {
        if ($line -eq 'BEGIN:VEVENT') { $cur = @{}; continue }
        if ($line -eq 'END:VEVENT') { if ($cur) { [void]$events.Add($cur) }; $cur = $null; continue }
        if (-not $cur) { continue }
        $colon = $line.IndexOf(':')
        if ($colon -lt 1) { continue }
        $head = $line.Substring(0, $colon)
        $value = $line.Substring($colon + 1)
        $parts = $head -split ';'
        $name = $parts[0].ToUpperInvariant()
        $params = @{}
        foreach ($p in $parts[1..($parts.Count)]) {
            if ($p -and $p.Contains('=')) { $kv = $p -split '=', 2; $params[$kv[0].ToUpperInvariant()] = $kv[1] }
        }
        if ($name -eq 'EXDATE') {
            if (-not $cur.ContainsKey('EXDATE')) { $cur['EXDATE'] = New-Object System.Collections.ArrayList }
            foreach ($v in $value -split ',') { [void]$cur['EXDATE'].Add(@{ Value = $v; Params = $params }) }
            continue
        }
        if (-not $cur.ContainsKey($name)) { $cur[$name] = @{ Value = $value; Params = $params } }
    }
    return $events
}

# The starts of a repeating event inside the window (RRULE: DAILY, WEEKLY with BYDAY, MONTHLY by day
# of month; INTERVAL, COUNT, UNTIL). Counted on the event's own clock, so summer time stays right.
$DayCodes = @{ SU = 0; MO = 1; TU = 2; WE = 3; TH = 4; FR = 5; SA = 6 }
function Expand-Rule($start, [string]$rule, [datetime]$fromUtc, [datetime]$toUtc) {
    $r = @{}
    foreach ($kv in $rule -split ';') { $p = $kv -split '=', 2; if ($p.Count -eq 2) { $r[$p[0].ToUpperInvariant()] = $p[1] } }
    $freq = $r['FREQ']
    $interval = 1; if ($r['INTERVAL']) { $interval = [int]$r['INTERVAL'] }
    $count = 0; if ($r['COUNT']) { $count = [int]$r['COUNT'] }
    $untilUtc = $toUtc
    if ($r['UNTIL']) { $u = (Read-IcsTime $r['UNTIL'] @{}).Utc; if ($u -lt $untilUtc) { $untilUtc = $u } }
    $out = New-Object System.Collections.ArrayList
    $wall0 = $start.Wall
    $made = 0
    $days = @()
    if ($freq -eq 'WEEKLY') {
        if ($r['BYDAY']) { foreach ($d in $r['BYDAY'] -split ',') { $code = $d.Substring($d.Length - 2); if ($DayCodes.ContainsKey($code)) { $days += $DayCodes[$code] } } }
        if ($days.Count -eq 0) { $days = @([int]$wall0.DayOfWeek) }
        $days = $days | Sort-Object
    }
    for ($i = 0; $i -lt 2000; $i++) {
        $candidates = @()
        if ($freq -eq 'DAILY') { $candidates = @($wall0.AddDays($i * $interval)) }
        elseif ($freq -eq 'WEEKLY') {
            $weekStart = $wall0.AddDays(-[int]$wall0.DayOfWeek).AddDays(7 * $i * $interval)
            foreach ($d in $days) { $c = $weekStart.AddDays($d); if ($c -ge $wall0) { $candidates += $c } }
        }
        elseif ($freq -eq 'MONTHLY') {
            $c = $wall0.AddMonths($i * $interval)
            if ($c.Day -eq $wall0.Day) { $candidates = @($c) }
        }
        else { break }
        foreach ($c in $candidates) {
            $cu = if ($start.AllDay) { [System.TimeZoneInfo]::ConvertTimeToUtc($c, $LocalTz) } else { [System.TimeZoneInfo]::ConvertTimeToUtc([datetime]::SpecifyKind($c, 'Unspecified'), $start.Zone) }
            if ($cu -gt $untilUtc) { return $out }
            $made++
            if ($count -gt 0 -and $made -gt $count) { return $out }
            if ($cu -ge $fromUtc) { [void]$out.Add($cu) }
        }
    }
    return $out
}

function To-Unix([datetime]$utc) { return [long]([DateTimeOffset]::new([datetime]::SpecifyKind($utc, 'Utc')).ToUnixTimeSeconds()) }

function Lua-String([string]$text, [int]$max, [string]$indent = '') {
    if ($null -eq $text) { return '""' }
    $text = $text -replace "`r", ''
    $text = [regex]::Replace($text, '[\x00-\x08\x0B-\x1F\x7F]', '')
    $text = [regex]::Replace($text, '[\uD800-\uDFFF\uFE0F\u200D]', '')   # emoji: the game font has none
    $text = ($text -replace '[ \t]{2,}', ' ') -replace '(?m)^ | $', ''
    $text = $text -replace '\|', '||'        # a lone | is a markup code in the game
    if ($max -gt 0 -and $text.Length -gt $max) { $text = $text.Substring(0, $max).TrimEnd() + '...' }
    # 1.1.3: a long text is written as pieces joined with .., one piece per line, so no line of
    # Calendar.lua is wider than 140 characters (the addon checker's limit).
    $pieces = New-Object System.Collections.ArrayList
    $piece = New-Object System.Text.StringBuilder
    foreach ($ch in $text.ToCharArray()) {
        $out = switch ($ch) { '\' { '\\' } '"' { '\"' } "`n" { '\n' } default { "$ch" } }
        if ($piece.Length + $out.Length -gt $LuaPiece) { [void]$pieces.Add('"' + $piece + '"'); [void]$piece.Clear() }
        [void]$piece.Append($out)
    }
    [void]$pieces.Add('"' + $piece + '"')
    return $pieces -join " ..`n$indent"
}

# Comma-separated items packed into lines no wider than $LuaWidth, each line starting with $indent.
function Pack-Lines([string[]]$items, [string]$indent) {
    $out = New-Object System.Collections.ArrayList
    $line = ''
    foreach ($item in $items) {
        if ($line -and ($indent.Length + $line.Length + $item.Length + 2) -gt $LuaWidth) {
            [void]$out.Add($indent + $line.TrimEnd()); $line = ''
        }
        $line += $item + ', '
    }
    if ($line) { [void]$out.Add($indent + $line.TrimEnd()) }
    return $out -join "`n"
}

# One sesh website call (tRPC, batched). Answers the parsed results, or throws.
$Script:SignInState = ''
$SeshBase = 'https://sesh.fyi'
function Invoke-Sesh($seshLogin, [string]$procs, $inputs) {
    $map = [ordered]@{}
    for ($i = 0; $i -lt $inputs.Count; $i++) { $map["$i"] = $inputs[$i] }
    $q = [Uri]::EscapeDataString(($map | ConvertTo-Json -Compress -Depth 5))
    $client = New-Object System.Net.WebClient
    $client.Encoding = [System.Text.Encoding]::UTF8
    $client.Headers.Add('User-Agent', "FurysGuildToolsetCalendar/$HelperVersion")
    $client.Headers.Add('access_token', $seshLogin.a)
    $client.Headers.Add('token_type', $seshLogin.t)
    $text = $client.DownloadString("$SeshBase/trpc/$($procs)?batch=1&input=$q")
    return @($text | ConvertFrom-Json)
}

# The sign-ups of one sesh event: @{ name; limit; people = @(names) } per sign-up option, in order.
function Get-SignUps($seshLogin, [string]$server, [string]$eventId) {
    $head = Invoke-Sesh $seshLogin 'event.getListItem' @(@{ guild_id = $server; message_id = $eventId })
    $data = $head[0].result.data
    if (-not $data -or -not $data.rsvp_options) { return $null }
    $opts = @($data.rsvp_options | Sort-Object { [int]$_.index })
    $inputs = @(); foreach ($o in $opts) { $inputs += @{ guild_id = $server; message_id = $eventId; rsvp_option_id = "$($o.id)" } }
    $procs = (@('event.rsvpedUsers') * $opts.Count) -join ','
    $users = Invoke-Sesh $seshLogin $procs $inputs
    $roles = @()
    for ($i = 0; $i -lt $opts.Count; $i++) {
        $names = @(); foreach ($u in @($users[$i].result.data)) { if ($u -and $u.name) { $names += "$($u.name)" } }
        $limit = 0; if ($opts[$i].limit) { $limit = [int]$opts[$i].limit }
        $roles += @{ name = "$($opts[$i].name)"; limit = $limit; people = $names }
    }
    return $roles
}

function Get-HttpStatus($err) {
    $ex = $err.Exception
    while ($ex) { if ($ex.Response -and $ex.Response.StatusCode) { return [int]$ex.Response.StatusCode }; $ex = $ex.InnerException }
    return 0
}

# ---------------------------------------------------------------------------------------------
# Read each guild's feed, write Calendar.lua
# ---------------------------------------------------------------------------------------------
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
$nowUtc = [datetime]::UtcNow
$fromUtc = $nowUtc.AddDays(-$PastDays)
$toUtc = $nowUtc.AddDays($AheadDays)
$guildBlocks = New-Object System.Collections.ArrayList
$total = 0
$seshLogin = Read-SignIn
if ($seshLogin) { $Script:SignInState = 'ok' } else { $Script:SignInState = 'none' }
$signFrom = To-Unix $nowUtc.AddDays(-$SignUpPastDays)
$signTo = To-Unix $nowUtc.AddDays($SignUpAheadDays)
$signCount = 0
# 1.1.2 (Q216): the 15 minute task asked sesh twice for every event on every run. Now an event's
# sign-ups are asked for once an hour, and on every run only when it starts within a day (or began
# in the last 3 hours). In between, the last answer is written again. A run by hand (no -Quiet)
# asks for all of them. The answers are kept in signups.json beside the log.
$SignCacheFile = Join-Path $StateDir 'signups.json'
$signCache = $null
if ($seshLogin -and $Quiet -and (Test-Path $SignCacheFile)) {
    try { $signCache = [System.IO.File]::ReadAllText($SignCacheFile, [System.Text.Encoding]::UTF8) | ConvertFrom-Json } catch { $signCache = $null }
    if ($signCache -and ("$($signCache.state)" -ne 'ok' -or -not $signCache.events)) { $signCache = $null }
}
$nowUnix = To-Unix $nowUtc
$signKept = @{}
$signReused = 0
# The last answer for an event, when it is still new enough to write again; otherwise $null.
function Get-KeptSignUps($it) {
    if (-not $signCache) { return $null }
    if ($it.S -ge ($nowUnix - 3 * 3600) -and $it.S -le ($nowUnix + $SignUpSoonHours * 3600)) { return $null }
    $old = $signCache.events.PSObject.Properties[$it.Id]
    if (-not $old -or -not $old.Value) { return $null }
    $age = $nowUnix - [long]$old.Value.at
    if ($age -lt 0 -or $age -ge (($SignUpEveryMinutes - 5) * 60)) { return $null }
    if ($old.Value.none) { return @{ at = [long]$old.Value.at; none = $true; roles = $null } }
    if (-not $old.Value.roles) { return $null }
    $roles = @()
    foreach ($r in @($old.Value.roles)) {
        $names = @(); foreach ($n in @($r.people)) { if ($n) { $names += "$n" } }
        $roles += @{ name = "$($r.name)"; limit = [int]$r.limit; people = $names }
    }
    return @{ at = [long]$old.Value.at; roles = $roles }
}

foreach ($guildId in $links.Keys) {
    $url = $links[$guildId]
    $cache = Join-Path $StateDir ("cache\{0}.ics" -f $guildId)
    $err = ''
    $ics = $null
    try {
        $client = New-Object System.Net.WebClient
        $client.Encoding = [System.Text.Encoding]::UTF8
        $client.Headers.Add('User-Agent', "FurysGuildToolsetCalendar/$HelperVersion")
        $ics = $client.DownloadString($url)
        if ($ics -notmatch 'BEGIN:VCALENDAR') { throw "That link didn't give a calendar. Check it is the link from /link." }
        [System.IO.File]::WriteAllText($cache, $ics, (New-Object System.Text.UTF8Encoding $false))
    } catch {
        $ex = $_.Exception
        while ($ex.InnerException) { $ex = $ex.InnerException }
        $err = $ex.Message -replace '[\r\n]+', ' '
        Say ("Guild {0}: couldn't read sesh: {1}" -f $guildId, $err)
        if (Test-Path $cache) { $ics = [System.IO.File]::ReadAllText($cache, [System.Text.Encoding]::UTF8); Say "  Using the last calendar read instead." }
    }
    $items = New-Object System.Collections.ArrayList
    if ($ics) {
        $events = Read-Ics $ics
        # Changed single dates of a repeating event (RECURRENCE-ID) replace that date.
        $moved = @{}
        foreach ($e in $events) {
            if ($e['RECURRENCE-ID'] -and $e['UID']) {
                try {
                    $rid = Read-IcsTime $e['RECURRENCE-ID'].Value $e['RECURRENCE-ID'].Params
                    $moved[$e['UID'].Value + '|' + (To-Unix $rid.Utc)] = $true
                } catch { }
            }
        }
        $unread = 0
        foreach ($e in $events) {
          # 1.1.1: an event whose dates can't be read is left out (it stopped the whole run before).
          try {
            if (-not $e['DTSTART']) { continue }
            if ($e['STATUS'] -and $e['STATUS'].Value -eq 'CANCELLED') { continue }
            $start = Read-IcsTime $e['DTSTART'].Value $e['DTSTART'].Params
            $length = [TimeSpan]::Zero
            if ($e['DTEND']) { $length = (Read-IcsTime $e['DTEND'].Value $e['DTEND'].Params).Utc - $start.Utc }
            $uid = if ($e['UID']) { $e['UID'].Value } else { '' }
            $skip = @{}
            if ($e['EXDATE']) { foreach ($x in $e['EXDATE']) { $skip[(To-Unix (Read-IcsTime $x.Value $x.Params).Utc)] = $true } }
            $starts = @()
            if ($e['RRULE'] -and -not $e['RECURRENCE-ID']) { $starts = Expand-Rule $start $e['RRULE'].Value $fromUtc $toUtc }
            elseif ($start.Utc -ge $fromUtc -and $start.Utc -le $toUtc) { $starts = @($start.Utc) }
            foreach ($s in $starts) {
                $su = To-Unix $s
                if ($skip.ContainsKey($su)) { continue }
                if ($e['RRULE'] -and $moved.ContainsKey($uid + '|' + $su)) { continue }
                [void]$items.Add([pscustomobject]@{
                    S = $su; E = if ($length.TotalSeconds -gt 0) { $su + [long]$length.TotalSeconds } else { 0 }
                    T = if ($e['SUMMARY']) { Unescape-Ics $e['SUMMARY'].Value } else { '(no name)' }
                    D = if ($e['DESCRIPTION']) { Unescape-Ics $e['DESCRIPTION'].Value } else { '' }
                    W = if ($e['LOCATION']) { Unescape-Ics $e['LOCATION'].Value } elseif ($e['CATEGORIES']) { Unescape-Ics $e['CATEGORIES'].Value } else { '' }
                    U = if ($e['URL']) { $e['URL'].Value } else { '' }
                    AllDay = $start.AllDay
                    # The sesh event id (the same number as in the sesh website's address); past ones end in -done.
                    # sesh writes each repeating event as its next date (UID = that date's event id) plus a
                    # repeat rule, so the id belongs to the first date only.
                    Id = if ($uid -match '^\d{15,22}$' -and (-not $e['RRULE'] -or $su -eq (To-Unix $start.Utc))) { $uid } else { '' }
                    Roles = $null
                })
            }
          } catch { $unread++ }
        }
        if ($unread -gt 0) { Say ("  Guild {0}: {1} event(s) left out, their dates couldn't be read." -f $guildId, $unread) }
    }
    $sorted = @($items | Sort-Object S | Select-Object -First $MaxEvents)
    if ($seshLogin -and $Script:SignInState -eq 'ok') {
        foreach ($it in $sorted) {
            if (-not $it.Id -or $it.S -lt $signFrom -or $it.S -gt $signTo) { continue }
            $kept = Get-KeptSignUps $it
            if ($kept) { $it.Roles = $kept.roles; $signKept[$it.Id] = $kept; if ($kept.roles) { $signReused++ }; continue }
            $failed = $false
            foreach ($server in @($seshLogin.servers)) {
                try { $it.Roles = Get-SignUps $seshLogin "$server" $it.Id }
                catch {
                    $code = Get-HttpStatus $_
                    if ($code -eq 401) { $Script:SignInState = 'expired'; Say "The sesh sign-in has run out (it lasts 7 days). Run Calendar helper.cmd and pick Sign in to sesh."; break }
                    Say ("  Sign-ups for {0}: {1}" -f $it.T, ($_.Exception.Message -replace '[\r\n]+', ' '))
                    $it.Roles = $null; $failed = $true
                }
                if ($it.Roles) { $signCount++; $signKept[$it.Id] = @{ at = $nowUnix; roles = $it.Roles }; break }
            }
            if ($Script:SignInState -ne 'ok') { break }
            # an event sesh has no sign-ups for is asked about again in an hour too
            if (-not $it.Roles -and -not $failed) { $signKept[$it.Id] = @{ at = $nowUnix; none = $true } }
        }
    }
    # One field per line (1.1.3), so no line is wider than the addon checker's limit.
    $lines = New-Object System.Collections.ArrayList
    $in = ' ' * 16
    foreach ($it in $sorted) {
        $parts = @("s = $($it.S)")
        if ($it.E -gt 0) { $parts[0] += ", e = $($it.E)" }
        $parts += 't = ' + (Lua-String $it.T 120 ($in + '    '))
        if ($it.D) { $parts += 'd = ' + (Lua-String $it.D $MaxDesc ($in + '    ')) }
        if ($it.W) { $parts += 'w = ' + (Lua-String $it.W 80 ($in + '    ')) }
        if ($it.U) { $parts += 'u = ' + (Lua-String $it.U 300 ($in + '    ')) }
        if ($it.AllDay) { $parts += 'allDay = true' }
        if ($it.Id) { $parts += 'id = "' + $it.Id + '"' }
        if ($it.Roles) {
            $rl = @()
            foreach ($r in $it.Roles) {
                $ppl = @(); foreach ($n in $r.people) { $ppl += (Lua-String $n 60 ($in + '            ')) }
                $role = "$in    { n = " + (Lua-String $r.name 40 ($in + '        ')) + ', l = ' + $r.limit + ', p = {'
                if ($ppl.Count -gt 0) { $role += "`n" + (Pack-Lines $ppl ($in + '        ')) + "`n$in    } }," }
                else { $role += ' } },' }
                $rl += $role
            }
            $parts += "r = {`n" + ($rl -join "`n") + "`n$in}"
        }
        $body = ($parts | ForEach-Object { "$in$_," }) -join "`n"
        [void]$lines.Add("            {`n$body`n            },")
    }
    $errText = if ($err) { ', err = ' + (Lua-String $err 200) } else { '' }
    [void]$guildBlocks.Add("        [$guildId] = { count = $($sorted.Count)$errText, events = {`n" + ($lines -join "`n") + "`n        } },")
    $total += $sorted.Count
    Say ("Guild {0}: {1} events from {2} to {3}." -f $guildId, $sorted.Count, $fromUtc.ToLocalTime().ToString('MMM d'), $toUtc.ToLocalTime().ToString('MMM d'))
}

$lua = @"
-- Fury's Guild Toolset: the Calendar tab's events from sesh. Written by the Calendar helper
-- $HelperVersion on $(Get-Date -Format 'yyyy-MM-dd HH:mm'). Every run writes it again: don't edit it by hand.
FurysGuildToolset.calendarFeed = {
    read = $(To-Unix $nowUtc),
    helper = "$HelperVersion",
    signin = "$($Script:SignInState)",
    guilds = {
$($guildBlocks -join "`n")
    },
}
"@
$tmp = $OutFile + '.tmp'
New-Item -ItemType Directory -Force -Path (Split-Path $OutFile -Parent) | Out-Null
[System.IO.File]::WriteAllText($tmp, $lua, (New-Object System.Text.UTF8Encoding $false))
Move-Item -Force $tmp $OutFile
if ($seshLogin) {
    Say ("Sign-ups read for {0} event(s), kept from the last hour for {1}." -f $signCount, $signReused)
    $keep = @{ state = $Script:SignInState; events = $signKept }
    try { [System.IO.File]::WriteAllText($SignCacheFile, ($keep | ConvertTo-Json -Depth 7 -Compress), (New-Object System.Text.UTF8Encoding $false)) } catch { }
}
if ($seshLogin) {
    $until = $null
    if ($seshLogin.expires) { try { $until = ([datetimeoffset]::Parse("$($seshLogin.expires)")).UtcDateTime } catch { } }
    if (-not $until -and $Script:SignInState -eq 'ok') {
        $until = Get-SignInExpiry $seshLogin
        if ($until) { $seshLogin | Add-Member -NotePropertyName expires -NotePropertyValue $until.ToString('o') -Force; Save-SignIn $seshLogin }
    }
    $renew = "Double-click Calendar helper.cmd and pick 3 Sign in to sesh."
    if ($Script:SignInState -eq 'expired' -or ($until -and $until -le $nowUtc)) {
        Show-Reminder 'expired' "Your sesh sign-in has run out, so sign-ups aren't read. $renew"
    } elseif ($until -and $until -le $nowUtc.AddDays(1)) {
        Show-Reminder 'soon' ("Your sesh sign-in runs out {0}. $renew" -f $until.ToLocalTime().ToString('ddd h:mm tt'))
    }
}
Say ("Wrote {0} events for {1} guild(s). The game shows them at your next login or /reloadui." -f $total, $links.Count)
exit 0
