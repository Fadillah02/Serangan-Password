#Requires -Version 5.1
<#
.SYNOPSIS
    Password Strength Analyzer GUI
.DESCRIPTION
    Analyze password strength
.EXAMPLE
    .\password-analyzer.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Password Strength Analyzer - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "PASSWORD STRENGTH ANALYZER"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$passLabel = New-Object System.Windows.Forms.Label
$passLabel.Text = "Password:"
$passLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$passLabel.ForeColor = [System.Drawing.Color]::White
$passLabel.Size = New-Object System.Drawing.Size(80, 25)
$passLabel.Location = New-Object System.Drawing.Point(20, 60)
$form.Controls.Add($passLabel)

$passTextBox = New-Object System.Windows.Forms.TextBox
$passTextBox.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$passTextBox.Size = New-Object System.Drawing.Size(300, 25)
$passTextBox.Location = New-Object System.Drawing.Point(100, 60)
$form.Controls.Add($passTextBox)

$analyzeBtn = New-Object System.Windows.Forms.Button
$analyzeBtn.Text = "ANALYZE"
$analyzeBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$analyzeBtn.Size = New-Object System.Drawing.Size(120, 30)
$analyzeBtn.Location = New-Object System.Drawing.Point(410, 58)
$analyzeBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215)
$analyzeBtn.ForeColor = [System.Drawing.Color]::White
$analyzeBtn.FlatStyle = "Flat"
$form.Controls.Add($analyzeBtn)

$outputTextBox = New-Object System.Windows.Forms.TextBox
$outputTextBox.Font = New-Object System.Drawing.Font("Consolas", 9)
$outputTextBox.Size = New-Object System.Drawing.Size(760, 430)
$outputTextBox.Location = New-Object System.Drawing.Point(20, 100)
$outputTextBox.Multiline = $true
$outputTextBox.ScrollBars = "Both"
$outputTextBox.ReadOnly = $true
$outputTextBox.BackColor = [System.Drawing.Color]::FromArgb(0, 0, 0)
$outputTextBox.ForeColor = [System.Drawing.Color]::Lime
$form.Controls.Add($outputTextBox)

$analyzeBtn.Add_Click({
    $outputTextBox.Clear()
    $pass = $passTextBox.Text
    
    $score = 0
    $outputTextBox.AppendText("=== PASSWORD ANALYSIS ===`r`n`r`n")
    $outputTextBox.AppendText("Length: $($pass.Length)`r`n")
    
    if ($pass.Length -ge 8) { $score++; $outputTextBox.AppendText("[+] Length OK (>=8)`r`n") }
    else { $outputTextBox.AppendText("[-] Too short`r`n") }
    
    if ($pass -cmatch "[A-Z]") { $score++; $outputTextBox.AppendText("[+] Has uppercase`r`n") }
    else { $outputTextBox.AppendText("[-] No uppercase`r`n") }
    
    if ($pass -cmatch "[a-z]") { $score++; $outputTextBox.AppendText("[+] Has lowercase`r`n") }
    else { $outputTextBox.AppendText("[-] No lowercase`r`n") }
    
    if ($pass -match "[0-9]") { $score++; $outputTextBox.AppendText("[+] Has numbers`r`n") }
    else { $outputTextBox.AppendText("[-] No numbers`r`n") }
    
    if ($pass -match "[^a-zA-Z0-9]") { $score++; $outputTextBox.AppendText("[+] Has special chars`r`n") }
    else { $outputTextBox.AppendText("[-] No special chars`r`n") }
    
    $outputTextBox.AppendText("`r`nScore: $score/5`r`n")
})

$form.ShowDialog() | Out-Null
