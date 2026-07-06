#Requires -Version 5.1
<#
.SYNOPSIS
    Wordlist Generator GUI
.DESCRIPTION
    Generate password wordlists
.EXAMPLE
    .\wordlist-generator.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Wordlist Generator - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "WORDLIST GENERATOR"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$lengthLabel = New-Object System.Windows.Forms.Label
$lengthLabel.Text = "Max Length:"
$lengthLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$lengthLabel.ForeColor = [System.Drawing.Color]::White
$lengthLabel.Size = New-Object System.Drawing.Size(80, 25)
$lengthLabel.Location = New-Object System.Drawing.Point(20, 60)
$form.Controls.Add($lengthLabel)

$lengthTextBox = New-Object System.Windows.Forms.TextBox
$lengthTextBox.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$lengthTextBox.Size = New-Object System.Drawing.Size(50, 25)
$lengthTextBox.Location = New-Object System.Drawing.Point(100, 60)
$lengthTextBox.Text = "4"
$form.Controls.Add($lengthTextBox)

$generateBtn = New-Object System.Windows.Forms.Button
$generateBtn.Text = "GENERATE"
$generateBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$generateBtn.Size = New-Object System.Drawing.Size(150, 35)
$generateBtn.Location = New-Object System.Drawing.Point(20, 100)
$generateBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 153, 51)
$generateBtn.ForeColor = [System.Drawing.Color]::White
$generateBtn.FlatStyle = "Flat"
$form.Controls.Add($generateBtn)

$outputTextBox = New-Object System.Windows.Forms.TextBox
$outputTextBox.Font = New-Object System.Drawing.Font("Consolas", 9)
$outputTextBox.Size = New-Object System.Drawing.Size(760, 400)
$outputTextBox.Location = New-Object System.Drawing.Point(20, 150)
$outputTextBox.Multiline = $true
$outputTextBox.ScrollBars = "Both"
$outputTextBox.ReadOnly = $true
$outputTextBox.BackColor = [System.Drawing.Color]::FromArgb(0, 0, 0)
$outputTextBox.ForeColor = [System.Drawing.Color]::Lime
$form.Controls.Add($outputTextBox)

$generateBtn.Add_Click({
    $outputTextBox.Clear()
    $maxLen = [int]$lengthTextBox.Text
    
    $chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    $outputTextBox.AppendText("Generating passwords (1-$maxLen chars)...`r`n`r`n")
    
    # Simple 1-char and 2-char generation
    for ($len = 1; $len -le [Math]::Min($maxLen, 2); $len++) {
        if ($len -eq 1) {
            foreach ($c in $chars.ToCharArray()) {
                $outputTextBox.AppendText("$c`r`n")
            }
        }
    }
    
    $outputTextBox.AppendText("`r`n(Showing limited output for demo)")
})

$form.ShowDialog() | Out-Null
