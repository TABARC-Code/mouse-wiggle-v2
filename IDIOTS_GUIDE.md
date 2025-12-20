## `IDIOTS_GUIDE.md`

```markdown
# The Idiot’s Guide to mouse-wiggle v2

Author: TABARC-Code  
Plugin URI: https://github.com/TABARC-Code/

This guide assumes:
- you want your screen to stay awake
- you do not want a new hobby called “Windows power settings”
- you want results, not philosophy

## Step 1: Get the file somewhere sensible

Put `mouse-wiggle.ps1` in a folder you can find again.

Desktop works.
Downloads works.
A folder called “tools” works.

Do not bury it inside a maze of folders you’ll forget exists.

## Step 2: Run it

Right-click `mouse-wiggle.ps1`

Choose:
Run with PowerShell

A PowerShell window opens.
That window is the life support machine.
If you close it, the script stops. Immediately.

Minimise it if you like.
Closing it is how you kill it.

## Step 3: If PowerShell throws a tantrum

Sometimes Windows blocks scripts by default.

Open PowerShell and run:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
Then run the script again.

This is temporary.
It applies to the current PowerShell session only.
It is not admin.
It is not a security bypass.
It is PowerShell being less dramatic for five minutes.

Step 4: Decide if you want idle-only mode
By default, the script runs all the time.

If you only want it to nudge when you are idle:

Open the script in Notepad and change:

$idleOnly = $false

to:

$idleOnly = $true

Then adjust:

$idleThresholdSeconds = 60

That means it will only start lying after 60 seconds of no input.

Step 5: Decide if you want jitter
Jitter makes the timing less predictable.
If you don’t care, leave it.

If you want perfectly regular timing:

Set:

$jitterSeconds = 0

Step 6: Stop it
Ctrl+C in the PowerShell window.

Or close the window. Make a decision,

Nothing is installed.
Nothing remains running.
No uninstaller required.
It exits like a decent tool should.

Common mistakes
“I ran it and nothing happened”
Correct, i designed it this way.... It’s not meant to be flashy. It’s meant to quietly prevent idle.

“My cursor moved”
Yes, by one pixel, then back. That’s the mechanism. Tats thhe bloody point!!!!!

“I want it to start when I boot”
That’s a scheduled task problem, not a one-file script problem.
Different repo, different set of headaches. Matbe later.

“Is this safe”
It moves the mouse by one pixel and back.
If that’s unsafe, Windows is already on fire.

Final note
This scriptss intentionally simple.
Simple scripts break less.
Windows will still find ways to be annoying. Its like thats the business model.
