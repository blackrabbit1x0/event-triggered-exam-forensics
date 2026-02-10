# =========================================================
# EXAM MISCONDUCT EVIDENCE COLLECTOR
# Transparent | Local | Invigilator-Controlled
# Windows 10 / 11
# =========================================================

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName Microsoft.VisualBasic

Clear-Host

Write-Host "===============================================" -ForegroundColor Cyan
Write-Host " EXAM MISCONDUCT EVIDENCE COLLECTOR" -ForegroundColor Cyan
Write-Host " Transparent | Local | Invigilator-Controlled" -ForegroundColor DarkCyan
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""

# ---------------- STUDENT DETAILS ----------------
$studentName = Read-Host "Student Name"
$studentID   = Read-Host "Student ID"

# ---------------- EVIDENCE DIRECTORY ----------------
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$base = Join-Path $env:TEMP "exam_evidence_$timestamp"
New-Item -ItemType Directory -Path $base -Force | Out-Null

@"
Student Name : $studentName
Student ID   : $studentID
Timestamp    : $(Get-Date)
"@ | Out-File (Join-Path $base "student_info.txt")

# ---------------- CLIPBOARD ----------------
Write-Host "[+] Capturing clipboard text" -ForegroundColor Yellow
try {
    Get-Clipboard -Format Text | Out-File (Join-Path $base "clipboard.txt")
} catch {
    "No clipboard text present." | Out-File (Join-Path $base "clipboard.txt")
}

# ---------------- FIND BROWSER ----------------
Write-Host "[+] Locating browser" -ForegroundColor Yellow

$browserExe = $null
$browserName = ""

$chromePaths = @(
    "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
    "$env:ProgramFiles(x86)\Google\Chrome\Application\chrome.exe"
)

$edgePaths = @(
    "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe",
    "$env:ProgramFiles(x86)\Microsoft\Edge\Application\msedge.exe"
)

foreach ($p in $chromePaths) {
    if (Test-Path $p) { $browserExe = $p; $browserName = "Chrome"; break }
}

if (-not $browserExe) {
    foreach ($p in $edgePaths) {
        if (Test-Path $p) { $browserExe = $p; $browserName = "Edge"; break }
    }
}

if (-not $browserExe) {
    Write-Host "[!] No supported browser found" -ForegroundColor Red
    exit
}

Write-Host "[+] Using $browserName" -ForegroundColor Green

# ---------------- OPEN BROWSER ----------------
Start-Process $browserExe
Start-Sleep 4
try { [Microsoft.VisualBasic.Interaction]::AppActivate($browserName) | Out-Null } catch {}
Start-Sleep 1

# ---------------- OPEN HISTORY ----------------
Write-Host "[+] Opening browser history" -ForegroundColor Yellow
[System.Windows.Forms.SendKeys]::SendWait("^h")
Start-Sleep 2

# ---------------- SCREENSHOT ----------------
Write-Host "[+] Capturing browser history screenshot" -ForegroundColor Green
[System.Windows.Forms.SendKeys]::SendWait("%{PRTSC}")
Start-Sleep 1

$img = Get-Clipboard -Format Image
if ($img) {
    $img.Save((Join-Path $base "browser_history.png"),
        [System.Drawing.Imaging.ImageFormat]::Png)
}

# ---------------- PROCESSES ----------------
Write-Host "[+] Capturing running processes" -ForegroundColor Yellow
Get-Process | Select Name, Id, StartTime |
Out-File (Join-Path $base "processes.txt")

# ---------------- RECENT DOCUMENTS ----------------
Write-Host "[+] Capturing recent documents" -ForegroundColor Yellow
try {
    Get-ItemProperty HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\RecentDocs |
    Out-File (Join-Path $base "recent_docs.txt")
} catch {
    "Access denied to RecentDocs." | Out-File (Join-Path $base "recent_docs.txt")
}

# ---------------- ZIP ----------------
Write-Host "[+] Zipping evidence" -ForegroundColor Yellow
$zipPath = "$base.zip"
Compress-Archive -Path "$base\*" -DestinationPath $zipPath -Force

# ---------------- SEND TO N8N ----------------
Write-Host "[+] Sending to n8n webhook" -ForegroundColor Yellow
$uri = "http://localhost:32768/webhook-test/exam-evidence"

try {
    Invoke-RestMethod `
        -Uri $uri `
        -Method Post `
        -InFile $zipPath `
        -ContentType "application/zip" `
        -TimeoutSec 30

    Write-Host "[+] Upload successful ✅" -ForegroundColor Green
} catch {
    Write-Host "[!] Webhook failed, ZIP saved locally" -ForegroundColor Yellow
}

# ---------------- FINISH ----------------
Write-Host ""
Write-Host "===============================================" -ForegroundColor Green
Write-Host "FINISHED" -ForegroundColor Green
Write-Host $zipPath -ForegroundColor White
Write-Host "===============================================" -ForegroundColor Green

[System.Windows.Forms.MessageBox]::Show(
    "Evidence captured successfully.",
    "Exam Misconduct Evidence Collector"
) | Out-Null
