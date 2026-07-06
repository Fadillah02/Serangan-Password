#Requires -Version 5.1
<#
.SYNOPSIS
    LLMNR Poisoning GUI
.DESCRIPTION
    LLMNR/NBT-NS poisoning
.EXAMPLE
    .\llmnr-poison.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "LLMNR Poisoning - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "LLMNR/NBT-NS POISONING"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$outputTextBox = New-Object System.Windows.Forms.TextBox
$outputTextBox.Font = New-Object System.Drawing.Font("Consolas", 9)
$outputTextBox.Size = New-Object System.Drawing.Size(760, 480)
$outputTextBox.Location = New-Object System.Drawing.Point(20, 60)
$outputTextBox.Multiline = $true
$outputTextBox.ScrollBars = "Both"
$outputTextBox.ReadOnly = $true
$outputTextBox.BackColor = [System.Drawing.Color]::FromArgb(0, 0, 0)
$outputTextBox.ForeColor = [System.Drawing.Color]::Lime
$form.Controls.Add($outputTextBox)

$outputTextBox.AppendText("=== LLMNR/NBT-NS POISONING ===`r`n`r`n")
$outputTextBox.AppendText("How it works:`r`n")
$outputTextBox.AppendText("1. Victim queries for hostname`r`n")
$outputTextBox.AppendText("2. Attacker responds first`r`n")
$outputTextBox.AppendText("3. Victim sends hash to attacker`r`n`r`n")
$outputTextBox.AppendText("Tools:`r`n")
$outputTextBox.AppendText("- Responder`r`n")
$outputTextBox.AppendText("- Inveigh`r`n")
$outputTextBox.AppendText("- Metasploit`r`n`r`n")
$outputTextBox.AppendText("Crack with:`r`n")
$outputTextBox.AppendText("- hashcat`r`n")
$outputTextBox.AppendText("- john`r`n")

$form.ShowDialog() | Out-Null
