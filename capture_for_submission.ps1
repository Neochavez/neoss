<#
capture_for_submission.ps1

Runs the CPU monitor briefly, runs the PowerShell ping script, copies log files,
and captures full-screen screenshots into C:\Submission_Screenshots for submission.

Usage (run from an elevated PowerShell if needed):
    .\powershell\capture_for_submission.ps1 -DurationSeconds 12

#>

param(
    [int]$DurationSeconds = 12,
    [string]$OutDir = 'C:\Submission_Screenshots'
)

Write-Output "Preparing submission capture. Output directory: $OutDir"
New-Item -ItemType Directory -Path $OutDir -Force | Out-Null

$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Definition

# Start CPU monitor in a separate PowerShell process so it shows a window
$cpuScript = Join-Path $scriptRoot 'cpu_monitor.ps1'
if (Test-Path $cpuScript) {
    Write-Output "Starting CPU monitor in separate process (will run for $DurationSeconds s)..."
    $proc = Start-Process -FilePath 'powershell.exe' -ArgumentList "-NoProfile -ExecutionPolicy Bypass -Command & '$cpuScript'" -PassThru
    Start-Sleep -Seconds $DurationSeconds
    try { Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue } catch {}
    Write-Output "CPU monitor process stopped."
} else {
    Write-Warning "CPU monitor script not found at $cpuScript. Skipping CPU monitor run."
}

# Run the PowerShell ping script to generate its log
$pingScript = Join-Path $scriptRoot 'ping_computers.ps1'
if (Test-Path $pingScript) {
    Write-Output "Running PowerShell ping script to generate log..."
    & $pingScript | Out-Null
} else {
    Write-Warning "PowerShell ping script not found at $pingScript. Skipping."
}

# Copy known logs to output directory (if present)
Write-Output "Collecting logs..."
$cpuLog = 'C:\Logs\CPU_Usage.txt'
if (Test-Path $cpuLog) { Copy-Item -Path $cpuLog -Destination (Join-Path $OutDir 'CPU_Usage.txt') -Force }

# PowerShell ping log (patterned name)
$psPing = Get-ChildItem -Path 'C:\Logs' -Filter 'ping_results_*.log' -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1
if ($psPing) { Copy-Item -Path $psPing.FullName -Destination (Join-Path $OutDir $psPing.Name) -Force }

# Bash ping logs (if run under Git Bash / WSL earlier)
$bashLogs = Join-Path $scriptRoot '..\bash\logs'
if (Test-Path $bashLogs) {
    Get-ChildItem -Path $bashLogs -Filter 'ping_results_*.log' -ErrorAction SilentlyContinue | ForEach-Object {
        Copy-Item -Path $_.FullName -Destination (Join-Path $OutDir $_.Name) -Force
    }
}

# Capture full-screen screenshot(s)
Write-Output "Capturing full-screen screenshot(s)..."
Add-Type -AssemblyName System.Windows.Forms, System.Drawing

function Capture-Screenshot($path) {
    $screenWidth = [System.Windows.Forms.SystemInformation]::VirtualScreen.Width
    $screenHeight = [System.Windows.Forms.SystemInformation]::VirtualScreen.Height
    $bmp = New-Object System.Drawing.Bitmap $screenWidth, $screenHeight
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.CopyFromScreen([System.Windows.Forms.SystemInformation]::VirtualScreen.X, [System.Windows.Forms.SystemInformation]::VirtualScreen.Y, 0, 0, $bmp.Size)
    $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose(); $bmp.Dispose()
}

$screenshotPath = Join-Path $OutDir ("screenshot_{0}.png" -f (Get-Date -Format 'yyyyMMdd_HHmmss'))
Capture-Screenshot -path $screenshotPath
Write-Output "Saved screenshot: $screenshotPath"

Write-Output "Submission artifacts saved in: $OutDir"
Write-Output "You can open the files in Explorer: explorer.exe $OutDir"
