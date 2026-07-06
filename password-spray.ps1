#Requires -Version 5.1
<#
.SYNOPSIS
    Password Spray GUI
.DESCRIPTION
    Password spraying attack
.EXAMPLE
    .\password-spray.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Password Spray - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "PASSWORD SPRAYING"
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

$outputTextBox.AppendText("=== PASSWORD SPRAYING ===`r`n`r`n")
$outputTextBox.AppendText("Strategy:`r`n")
$outputTextBox.AppendText("- Try few passwords against many users`r`n")
$outputTextBox.AppendText("- Avoid account lockout`r`n")
$outputTextBox.AppendText("- Slow and stealthy`r`n`r`n")
$outputTextBox.AppendText("Common passwords:`r`n")
$outputTextBox.AppendText("Password123!`r`n")
$outputTextBox.AppendText("Summer2024!`r`n")
$outputTextBox.AppendText("Company123!`r`n`r`n")
$outputTextBox.AppendText("Tools:`r`n")
$outputTextBox.AppendText("- CrackMapExec`r`n")
$outputTextBox.AppendText("- Spray`r`n")
$outputTextBox.AppendText("- Hydra`r`n")

$form.ShowDialog() | Out-Null
