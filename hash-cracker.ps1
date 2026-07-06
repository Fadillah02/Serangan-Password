#Requires -Version 5.1
<#
.SYNOPSIS
    Hash Cracker GUI
.DESCRIPTION
    Crack password hashes
.EXAMPLE
    .\hash-cracker.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Hash Cracker - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "HASH CRACKER"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$hashLabel = New-Object System.Windows.Forms.Label
$hashLabel.Text = "Hash:"
$hashLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$hashLabel.ForeColor = [System.Drawing.Color]::White
$hashLabel.Size = New-Object System.Drawing.Size(50, 25)
$hashLabel.Location = New-Object System.Drawing.Point(20, 60)
$form.Controls.Add($hashLabel)

$hashTextBox = New-Object System.Windows.Forms.TextBox
$hashTextBox.Font = New-Object System.Drawing.Font("Consolas", 10)
$hashTextBox.Size = New-Object System.Drawing.Size(500, 25)
$hashTextBox.Location = New-Object System.Drawing.Point(70, 60)
$form.Controls.Add($hashTextBox)

$crackBtn = New-Object System.Windows.Forms.Button
$crackBtn.Text = "CRACK"
$crackBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$crackBtn.Size = New-Object System.Drawing.Size(120, 30)
$crackBtn.Location = New-Object System.Drawing.Point(580, 58)
$crackBtn.BackColor = [System.Drawing.Color]::FromArgb(200, 50, 50)
$crackBtn.ForeColor = [System.Drawing.Color]::White
$crackBtn.FlatStyle = "Flat"
$form.Controls.Add($crackBtn)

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

$crackBtn.Add_Click({
    $outputTextBox.Clear()
    $hash = $hashTextBox.Text
    
    $outputTextBox.AppendText("=== HASH IDENTIFICATION ===`r`n`r`n")
    
    if ($hash.Length -eq 32) {
        $outputTextBox.AppendText("Likely: MD5`r`n")
    } elseif ($hash.Length -eq 40) {
        $outputTextBox.AppendText("Likely: SHA1`r`n")
    } elseif ($hash.Length -eq 64) {
        $outputTextBox.AppendText("Likely: SHA256`r`n")
    } elseif ($hash.Length -eq 96) {
        $outputTextBox.AppendText("Likely: SHA384`r`n")
    } elseif ($hash.Length -eq 128) {
        $outputTextBox.AppendText("Likely: SHA512`r`n")
    }
    
    $outputTextBox.AppendText("`r`nHash: $hash`r`n")
})

$form.ShowDialog() | Out-Null
