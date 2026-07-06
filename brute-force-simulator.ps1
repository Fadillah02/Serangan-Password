#Requires -Version 5.1
<#
.SYNOPSIS
    Brute Force Simulator GUI
.DESCRIPTION
    Simulate brute force attacks
.EXAMPLE
    .\brute-force-simulator.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Brute Force Simulator - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "BRUTE FORCE SIMULATOR"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$startBtn = New-Object System.Windows.Forms.Button
$startBtn.Text = "START SIMULATION"
$startBtn.Font = New-Object System.Drawing.Font("Segoe UI", 12, [System.Drawing.FontStyle]::Bold)
$startBtn.Size = New-Object System.Drawing.Size(250, 40)
$startBtn.Location = New-Object System.Drawing.Point(255, 60)
$startBtn.BackColor = [System.Drawing.Color]::FromArgb(200, 50, 50)
$startBtn.ForeColor = [System.Drawing.Color]::White
$startBtn.FlatStyle = "Flat"
$form.Controls.Add($startBtn)

$outputTextBox = New-Object System.Windows.Forms.TextBox
$outputTextBox.Font = New-Object System.Drawing.Font("Consolas", 9)
$outputTextBox.Size = New-Object System.Drawing.Size(760, 430)
$outputTextBox.Location = New-Object System.Drawing.Point(20, 110)
$outputTextBox.Multiline = $true
$outputTextBox.ScrollBars = "Both"
$outputTextBox.ReadOnly = $true
$outputTextBox.BackColor = [System.Drawing.Color]::FromArgb(0, 0, 0)
$outputTextBox.ForeColor = [System.Drawing.Color]::Lime
$form.Controls.Add($outputTextBox)

$startBtn.Add_Click({
    $outputTextBox.Clear()
    $outputTextBox.AppendText("=== BRUTE FORCE SIMULATION ===`r`n`r`n")
    $outputTextBox.AppendText("Target: localhost`r`n")
    $outputTextBox.AppendText("Service: SSH`r`n")
    $outputTextBox.AppendText("Wordlist: common_passwords.txt`r`n`r`n")
    $outputTextBox.AppendText("Attempting password 1/100...`r`n")
    $outputTextBox.AppendText("Attempting password 2/100...`r`n")
    $outputTextBox.AppendText("...`r`n")
    $outputTextBox.AppendText("Attempting password 100/100...`r`n`r`n")
    $outputTextBox.AppendText("=== SIMULATION COMPLETE ===`r`n")
})

$form.ShowDialog() | Out-Null
