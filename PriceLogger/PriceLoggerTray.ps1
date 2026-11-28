# Forever Gold Assistant price logger: a small window with a tray icon that runs
# fga_price_logger.py every hour. Closing or minimizing the window keeps it running
# in the tray; Exit is on the tray icon's menu. -Minimized starts in the tray (used
# by "Start with Windows"). Start it with PriceLogger.bat.
param([switch]$Minimized)

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

$self = $MyInvocation.MyCommand.Path
$here = Split-Path -Parent $self
$loggerPy = Join-Path $here 'fga_price_logger.py'
$wowFile = Join-Path $env:USERPROFILE '.fga_wow_path.txt'
$logFile = Join-Path $env:USERPROFILE '.fga_price_logger.log'
$checkFile = Join-Path $env:TEMP 'fga_price_logger_check.txt'
$lnkPath = Join-Path ([Environment]::GetFolderPath('Startup')) 'FGA price logger.lnk'
$intervalMinutes = 60
$startupDelayMinutes = 5

# One copy at a time: starting it again just shows the running one.
$created = $false
$showEvent = New-Object System.Threading.EventWaitHandle($false, [System.Threading.EventResetMode]::AutoReset, 'Local\FGAPriceLoggerShow', [ref]$created)
if (-not $created) {
    [void]$showEvent.Set()
    exit
}

function Find-Python {
    $probe = 'import sys; print(sys.executable) if sys.version_info >= (3, 8) else sys.exit(1)'
    foreach ($candidate in @(@('py', '-3'), @('python'))) {
        $cmd = Get-Command $candidate[0] -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
        if (-not $cmd) { continue }
        $cmdArgs = @($candidate | Select-Object -Skip 1) + @('-c', $probe)
        try { $out = & $cmd.Source @cmdArgs 2>$null } catch { continue }
        if ($LASTEXITCODE -eq 0 -and $out) { return ([string]($out | Select-Object -First 1)).Trim() }
    }
    return $null
}

$python = Find-Python
if (-not $python) {
    [void][System.Windows.Forms.MessageBox]::Show("Python 3.8 or later is needed. Double-click PriceLogger.bat to install it.", 'FGA price logger', 'OK', 'Warning')
    exit
}

function Quote([string]$s) { return '"' + $s + '"' }

function Get-SavedWow {
    if (Test-Path -LiteralPath $wowFile) {
        $line = Get-Content -LiteralPath $wowFile -TotalCount 1
        if ($line) { return $line.Trim().Trim('"') }
    }
    return $null
}

function Get-WowLabel {
    $saved = Get-SavedWow
    if ($saved) { return $saved }
    $found = & $python $loggerPy --find-wow 2>$null
    if ($LASTEXITCODE -eq 0 -and $found) { return ([string]$found).Trim() + '  (found automatically)' }
    return 'not found: click Change and choose your World of Warcraft folder'
}

# --- Window ---------------------------------------------------------------------------
$form = New-Object System.Windows.Forms.Form
$form.Text = 'Forever Gold Assistant price logger'
$form.Size = New-Object System.Drawing.Size(660, 470)
$form.MinimumSize = New-Object System.Drawing.Size(560, 380)
$form.StartPosition = 'CenterScreen'
$form.Icon = [System.Drawing.SystemIcons]::Information

function New-Label($text, $x, $y, $w) {
    $l = New-Object System.Windows.Forms.Label
    $l.Text = $text
    $l.Location = New-Object System.Drawing.Point($x, $y)
    $l.Size = New-Object System.Drawing.Size($w, 20)
    $l.AutoEllipsis = $true
    $form.Controls.Add($l)
    return $l
}
function New-Button($text, $x, $y, $w) {
    $b = New-Object System.Windows.Forms.Button
    $b.Text = $text
    $b.Location = New-Object System.Drawing.Point($x, $y)
    $b.Size = New-Object System.Drawing.Size($w, 28)
    $form.Controls.Add($b)
    return $b
}

$statusLabel = New-Label 'Starting...' 12 12 620
$statusLabel.Font = New-Object System.Drawing.Font($form.Font, [System.Drawing.FontStyle]::Bold)
$statusLabel.Anchor = 'Top, Left, Right'
$wowLabel = New-Label ('WoW folder: ' + (Get-WowLabel)) 12 38 520
$wowLabel.Anchor = 'Top, Left, Right'
$changeButton = New-Button 'Change...' 548 33 84
$changeButton.Anchor = 'Top, Right'
$nextLabel = New-Label '' 12 62 620
$nextLabel.Anchor = 'Top, Left, Right'

$logNowButton = New-Button 'Log now' 12 90 110
$checkButton = New-Button 'Check (changes nothing)' 130 90 170
$openLogButton = New-Button 'Open log' 308 90 90

$startupBox = New-Object System.Windows.Forms.CheckBox
$startupBox.Text = 'Start with Windows (in the tray)'
$startupBox.Location = New-Object System.Drawing.Point(410, 94)
$startupBox.Size = New-Object System.Drawing.Size(230, 22)
$startupBox.Checked = (Test-Path -LiteralPath $lnkPath)
$form.Controls.Add($startupBox)

$outputBox = New-Object System.Windows.Forms.TextBox
$outputBox.Multiline = $true
$outputBox.ReadOnly = $true
$outputBox.ScrollBars = 'Vertical'
$outputBox.WordWrap = $true
$outputBox.Font = New-Object System.Drawing.Font('Consolas', 9)
$outputBox.Location = New-Object System.Drawing.Point(12, 128)
$outputBox.Size = New-Object System.Drawing.Size(620, 262)
$outputBox.Anchor = 'Top, Bottom, Left, Right'
$outputBox.Text = "Logs the prices the TSM Desktop App downloads, every $intervalMinutes minutes while this runs.`r`nKeep the TSM Desktop App running too. In game, /reload to use the newest history.`r`n`r`nClick Check first to see that it finds your TSM data."
$form.Controls.Add($outputBox)

$hint = New-Label 'Closing or minimizing this window keeps it running in the tray. To quit, right-click the tray icon and choose Exit.' 12 398 620
$hint.ForeColor = [System.Drawing.Color]::DimGray
$hint.Anchor = 'Bottom, Left, Right'

# --- Tray icon ------------------------------------------------------------------------
$notify = New-Object System.Windows.Forms.NotifyIcon
$notify.Icon = [System.Drawing.SystemIcons]::Information
$notify.Text = 'FGA price logger'
$menu = New-Object System.Windows.Forms.ContextMenuStrip
$openItem = $menu.Items.Add('Open')
$logItem = $menu.Items.Add('Log now')
[void]$menu.Items.Add('-')
$exitItem = $menu.Items.Add('Exit')
$notify.ContextMenuStrip = $menu
$notify.Visible = $true

# --- Running the logger ---------------------------------------------------------------
$script:proc = $null
$script:exiting = $false
$script:toldTray = $false
$script:lastResult = 'Not logged yet.'
$script:nextRun = if ($Minimized) { (Get-Date).AddMinutes($startupDelayMinutes) } else { Get-Date }

function Show-Window {
    $form.Show()
    $form.WindowState = 'Normal'
    $form.Activate()
}

function Start-Logger([string[]]$extra, [string]$outFile, [string]$what) {
    if ($script:proc -and -not $script:proc.HasExited) { return }
    $argList = @((Quote $loggerPy))
    $wow = Get-SavedWow
    if ($wow) { $argList += @('--wow', (Quote $wow)) }
    $argList += $extra + @('--log', (Quote $outFile))
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $python
    $psi.Arguments = $argList -join ' '
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.WorkingDirectory = $here
    $script:procOut = $outFile
    $script:procWhat = $what
    $script:procLines = 0
    if (Test-Path -LiteralPath $outFile) { $script:procLines = @(Get-Content -LiteralPath $outFile).Count }
    $statusLabel.Text = "$what..."
    $script:proc = [System.Diagnostics.Process]::Start($psi)
}

function Complete-Logger {
    $code = $script:proc.ExitCode
    $script:proc = $null
    $lines = @()
    if (Test-Path -LiteralPath $script:procOut) { $lines = @(Get-Content -LiteralPath $script:procOut | Select-Object -Skip $script:procLines) }
    if ($lines.Count -eq 0) { $lines = @('(no messages)') }
    $outputBox.Text = ($lines -join "`r`n")
    $when = (Get-Date).ToString('ddd HH:mm')
    if ($code -eq 0) {
        $script:lastResult = "$($script:procWhat) finished $when."
    } else {
        $script:lastResult = "$($script:procWhat) needs attention ($when): see the messages below."
        if (-not $form.Visible) {
            $notify.ShowBalloonTip(5000, 'FGA price logger', 'The price logger needs attention. Open it to see why.', 'Warning')
        }
    }
    $statusLabel.Text = $script:lastResult
}

function Start-Hourly {
    $script:nextRun = (Get-Date).AddMinutes($intervalMinutes)
    Start-Logger @() $logFile 'Logging'
}

$timer = New-Object System.Windows.Forms.Timer
$timer.Interval = 1000
$timer.Add_Tick({
    if ($showEvent.WaitOne(0)) { Show-Window }
    if ($script:proc -and $script:proc.HasExited) { Complete-Logger }
    if (-not $script:proc -and (Get-Date) -ge $script:nextRun) { Start-Hourly }
    $next = 'Next log: ' + $script:nextRun.ToString('ddd HH:mm')
    $nextLabel.Text = $next
    $notify.Text = ('FGA price logger. ' + $next)
})

# --- Events ---------------------------------------------------------------------------
$logNowButton.Add_Click({ Start-Hourly })
$logItem.Add_Click({ Start-Hourly })
$checkButton.Add_Click({
    Remove-Item -LiteralPath $checkFile -ErrorAction SilentlyContinue
    Start-Logger @('--inspect') $checkFile 'Checking'
})
$openLogButton.Add_Click({
    if (Test-Path -LiteralPath $logFile) { Start-Process notepad.exe -ArgumentList (Quote $logFile) }
    else { [void][System.Windows.Forms.MessageBox]::Show('Nothing logged yet.', 'FGA price logger') }
})
$changeButton.Add_Click({
    $dialog = New-Object System.Windows.Forms.FolderBrowserDialog
    $dialog.Description = 'Choose your World of Warcraft folder (the one with _classic_era_ or _retail_ in it).'
    $saved = Get-SavedWow
    if ($saved -and (Test-Path -LiteralPath $saved)) { $dialog.SelectedPath = $saved }
    if ($dialog.ShowDialog($form) -eq 'OK') {
        Set-Content -LiteralPath $wowFile -Value $dialog.SelectedPath -Encoding UTF8
        $wowLabel.Text = 'WoW folder: ' + $dialog.SelectedPath
        Remove-Item -LiteralPath $checkFile -ErrorAction SilentlyContinue
        Start-Logger @('--inspect') $checkFile 'Checking'
    }
})
$startupBox.Add_CheckedChanged({
    if ($startupBox.Checked -eq (Test-Path -LiteralPath $lnkPath)) { return }
    if ($startupBox.Checked) {
        if ($here.StartsWith('\\')) {
            [void][System.Windows.Forms.MessageBox]::Show("This folder is inside WSL or on a network share:`r`n$here`r`n`r`nCopy the PriceLogger folder to a normal folder first (for example Documents) and start it from there, so it can start with Windows.", 'FGA price logger', 'OK', 'Warning')
            $startupBox.Checked = $false
            return
        }
        $shell = New-Object -ComObject WScript.Shell
        $link = $shell.CreateShortcut($lnkPath)
        $link.TargetPath = Join-Path $env:WINDIR 'System32\WindowsPowerShell\v1.0\powershell.exe'
        $link.Arguments = '-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File ' + (Quote $self) + ' -Minimized'
        $link.WorkingDirectory = $here
        $link.WindowStyle = 7
        $link.Description = 'Forever Gold Assistant price logger'
        $link.Save()
        $statusLabel.Text = "Starts with Windows, in the tray; first log $startupDelayMinutes minutes after you sign in."
    } else {
        Remove-Item -LiteralPath $lnkPath -ErrorAction SilentlyContinue
        $statusLabel.Text = 'No longer starts with Windows. Your price history is kept.'
    }
})

# Close and minimize both go to the tray; only Exit quits.
$form.Add_FormClosing({
    param($source, $e)
    if (-not $script:exiting -and $e.CloseReason -eq [System.Windows.Forms.CloseReason]::UserClosing) {
        $e.Cancel = $true
        $form.Hide()
        if (-not $script:toldTray) {
            $notify.ShowBalloonTip(4000, 'FGA price logger', 'Still logging in the tray. Right-click the icon to exit.', 'Info')
            $script:toldTray = $true
        }
    }
})
$form.Add_Resize({
    if ($form.WindowState -eq [System.Windows.Forms.FormWindowState]::Minimized) { $form.Hide() }
})
$notify.Add_MouseDoubleClick({ Show-Window })
$openItem.Add_Click({ Show-Window })
$exitItem.Add_Click({
    $script:exiting = $true
    $timer.Stop()
    $notify.Visible = $false
    $notify.Dispose()
    $form.Close()
    [System.Windows.Forms.Application]::Exit()
})

$context = New-Object System.Windows.Forms.ApplicationContext
if (-not $Minimized) { Show-Window }
$timer.Start()
[System.Windows.Forms.Application]::Run($context)
