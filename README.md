# mouse-wiggle-v2
Ok this Keeps Windows awake by nudging the mouse position by 1px and back. and jitters. You know wat tthis stuff does/

# mouse-wiggle v2

Author: TABARC-Code  
Plugin URI: https://github.com/TABARC-Code/

A PowerShell script that keeps Windows awake by faking the tiniest possible amount of “user activity”.

It nudges the mouse by one pixel, puts it back, then waits.

v2 adds two things that matter:
- optional idle-only mode, so it only lies when you’re not actually using the machine
- optional jitter, so it doesn’t run like a perfect 30-second heartbeat

If you were expecting a tray app, signing, installers, persistence, or any other grown-up software responsibilities, wrong repo.

This is a script. A small one. It does one job.

## What it does

By default, every 30 seconds (plus or minus a little jitter):
- reads current cursor position
- moves cursor +1px on X
- waits 80ms
- moves cursor back
- sleeps

If idle-only is enabled, it only does the above once you’ve been idle for a threshold.

## What it does not do, by design. Its simple for a reason do not at me.

- no installation
- no auto-start
- no background service
- no registry edits
- no network access
- no data collection
- no permanence

When the PowerShell window closes, it stops. Instantly. It will stop..

## Quick start

Save the script as `mouse-wiggle.ps1`.

Run it:
- Right-click the file
- Run with PowerShell

Stop it:
- Ctrl+C in the PowerShell window
- or close the window

## If PowerShell blocks scripts, it might, this will not start allowing some shadey government to watch your bloody mouse movement. Your fine.....

In the same PowerShell window, run:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass

Then run the script again.

This affects only that one PowerShell session.
It does'nt grant admin rights.
It does'nt “unlock everything”.
It just stops PowerShell sulking about local scripts for the duration of the session.

Settings you can change

Inside mouse-wiggle.ps1:

$intervalSeconds
base time between nudges

$jitterSeconds
random plus or minus jitter around the interval
set to 0 if you want a perfectly regular cadence

$idleOnly
set $true to only wiggle when idle

$idleThresholdSeconds
how many seconds of inactivity count as “idle” for idle-only mode

Versioning

This is v2 cause behaviour changed.
Idle-only and jitter are real feature changes, not formatting.  added new ideas as i had time.
