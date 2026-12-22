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
#   -Live <folder>                            another game folder (default Documents\Elder Scrolls Online\live)

param(
    [switch]$Quiet,
    [switch]$Install,
    [switch]$Uninstall,
    [string]$Live
)

$ErrorActionPreference = 'Stop'
$HelperVersion = '1.0.0'
$TaskName = "Fury's Guild Toolset Calendar"
$PastDays = 7          # events kept from this many days ago
$AheadDays = 62        # ... to this many days ahead
$MaxEvents = 400       # per guild
$MaxDesc = 600         # characters of description kept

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

function Lua-String([string]$text, [int]$max) {
    if ($null -eq $text) { return '""' }
    $text = $text -replace "`r", ''
    $text = [regex]::Replace($text, '[\x00-\x08\x0B-\x1F\x7F]', '')
    $text = [regex]::Replace($text, '[\uD800-\uDFFF\uFE0F\u200D]', '')   # emoji: the game font has none
    $text = ($text -replace '[ \t]{2,}', ' ') -replace '(?m)^ | $', ''
    $text = $text -replace '\|', '||'        # a lone | is a markup code in the game
    if ($max -gt 0 -and $text.Length -gt $max) { $text = $text.Substring(0, $max).TrimEnd() + '...' }
    $text = $text -replace '\\', '\\' -replace '"', '\"' -replace "`n", '\n'
    return '"' + $text + '"'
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
                $rid = Read-IcsTime $e['RECURRENCE-ID'].Value $e['RECURRENCE-ID'].Params
                $moved[$e['UID'].Value + '|' + (To-Unix $rid.Utc)] = $true
            }
        }
        foreach ($e in $events) {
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
                })
            }
        }
    }
    $sorted = @($items | Sort-Object S | Select-Object -First $MaxEvents)
    $lines = New-Object System.Collections.ArrayList
    foreach ($it in $sorted) {
        $parts = @("s = $($it.S)")
        if ($it.E -gt 0) { $parts += "e = $($it.E)" }
        $parts += 't = ' + (Lua-String $it.T 120)
        if ($it.D) { $parts += 'd = ' + (Lua-String $it.D $MaxDesc) }
        if ($it.W) { $parts += 'w = ' + (Lua-String $it.W 80) }
        if ($it.U) { $parts += 'u = ' + (Lua-String $it.U 300) }
        if ($it.AllDay) { $parts += 'allDay = true' }
        [void]$lines.Add('            { ' + ($parts -join ', ') + ' },')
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
    guilds = {
$($guildBlocks -join "`n")
    },
}
"@
$tmp = $OutFile + '.tmp'
New-Item -ItemType Directory -Force -Path (Split-Path $OutFile -Parent) | Out-Null
[System.IO.File]::WriteAllText($tmp, $lua, (New-Object System.Text.UTF8Encoding $false))
Move-Item -Force $tmp $OutFile
Say ("Wrote {0} events for {1} guild(s). The game shows them at your next login or /reloadui." -f $total, $links.Count)
exit 0
