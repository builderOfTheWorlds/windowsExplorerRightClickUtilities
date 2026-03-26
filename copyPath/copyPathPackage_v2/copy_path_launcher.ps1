# Copy Full Path - Multi-select launcher
# Each invocation appends its path to a temp file.
# Only the first invocation starts a delayed collector process.
# The collector waits briefly for all invocations to finish, then copies all paths to clipboard.

param([string]$Path)

$tempFile  = "$env:TEMP\CopyPathAccumulator.txt"
$lockFile  = "$env:TEMP\CopyPathCollector.lock"

# Append this path to the accumulator file (thread-safe via mutex)
$mutex = New-Object System.Threading.Mutex($false, "CopyPathAccumulatorMutex")
$mutex.WaitOne() | Out-Null
try {
    Add-Content -Path $tempFile -Value $Path -Encoding UTF8
} finally {
    $mutex.ReleaseMutex()
}

# Only start the collector if no other invocation already has
if (-not (Test-Path $lockFile)) {
    New-Item -Path $lockFile -ItemType File -Force | Out-Null

    # Launch the collector as a detached hidden process
    $collectorScript = @'
$tempFile = "$env:TEMP\CopyPathAccumulator.txt"
$lockFile = "$env:TEMP\CopyPathCollector.lock"

# Wait for Explorer to finish invoking for all selected files
Start-Sleep -Milliseconds 500

# Read all accumulated paths
$mutex = New-Object System.Threading.Mutex($false, "CopyPathAccumulatorMutex")
$mutex.WaitOne() | Out-Null
try {
    $paths = Get-Content -Path $tempFile -Encoding UTF8 -ErrorAction SilentlyContinue
    Remove-Item -Path $tempFile -Force -ErrorAction SilentlyContinue
} finally {
    $mutex.ReleaseMutex()
}
Remove-Item -Path $lockFile -Force -ErrorAction SilentlyContinue

if ($paths) {
    $joined = ($paths | Select-Object -Unique) -join "`r`n"
    Set-Clipboard -Value $joined
}
'@

    $encodedCollector = [Convert]::ToBase64String(
        [System.Text.Encoding]::Unicode.GetBytes($collectorScript)
    )

    Start-Process powershell.exe -ArgumentList @(
        "-NoProfile",
        "-ExecutionPolicy", "Bypass",
        "-WindowStyle", "Hidden",
        "-EncodedCommand", $encodedCollector
    ) -WindowStyle Hidden
}
