# mouse-wiggle v2.0
# Author: TABARC-Code
# Plugin URI: https://github.com/TABARC-Code/
#
# Keeps Windows awake by nudging the mouse position by 1px and back.
# Optional: only do it when idle.
# Optional: add jitter so it doesn’t look like a metronome.

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$intervalSeconds = 30
$jitterSeconds = 7            # random +/- jitter around the interval
$idleOnly = $false            # set $true to only wiggle when idle
$idleThresholdSeconds = 60    # only used if $idleOnly = $true

function Get-IdleSeconds {
    $sig = @"
using System;
using System.Runtime.InteropServices;
public static class IdleTime {
  [StructLayout(LayoutKind.Sequential)]
  struct LASTINPUTINFO { public uint cbSize; public uint dwTime; }
  [DllImport("user32.dll")] static extern bool GetLastInputInfo(ref LASTINPUTINFO plii);
  public static uint GetIdleSeconds() {
    LASTINPUTINFO lii = new LASTINPUTINFO();
    lii.cbSize = (uint)Marshal.SizeOf(lii);
    if (!GetLastInputInfo(ref lii)) return 0;
    return ((uint)Environment.TickCount - lii.dwTime) / 1000;
  }
}
"@
    if (-not ("IdleTime" -as [type])) { Add-Type $sig }
    return [IdleTime]::GetIdleSeconds()
}

Write-Host "Mouse wiggle running. Ctrl+C to stop."

try {
    while ($true) {
        if ($idleOnly) {
            $idle = Get-IdleSeconds
            if ($idle -lt $idleThresholdSeconds) {
                Start-Sleep -Seconds 5
                continue
            }
        }

        $pos = [System.Windows.Forms.Cursor]::Position
        [System.Windows.Forms.Cursor]::Position = New-Object System.Drawing.Point($pos.X + 1, $pos.Y)
        Start-Sleep -Milliseconds 80
        [System.Windows.Forms.Cursor]::Position = $pos

        $sleep = $intervalSeconds + (Get-Random -Minimum (-$jitterSeconds) -Maximum ($jitterSeconds + 1))
        if ($sleep -lt 5) { $sleep = 5 }
        Start-Sleep -Seconds $sleep
    }
}
catch [System.Management.Automation.PipelineStoppedException] {
}
catch {
    Write-Host "Stopped: $($_.Exception.Message)"
}
