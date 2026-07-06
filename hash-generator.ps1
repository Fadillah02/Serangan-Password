#Requires -Version 5.1
<#
.SYNOPSIS
    Hash Generator GUI
.DESCRIPTION
    Generate hashes dari text
.EXAMPLE
    .\hash-generator.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Hash Generator - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 500)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "HASH GENERATOR"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$inputLabel = New-Object System.Windows.Forms.Label
$inputLabel.Text = "Input Text:"
$inputLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$inputLabel.ForeColor = [System.Drawing.Color]::White
$inputLabel.Size = New-Object System.Drawing.Size(100, 25)
$inputLabel.Location = New-Object System.Drawing.Point(20, 60)
$form.Controls.Add($inputLabel)

$inputTextBox = New-Object System.Windows.Forms.TextBox
$inputTextBox.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$inputTextBox.Size = New-Object System.Drawing.Size(720, 25)
$inputTextBox.Location = New-Object System.Drawing.Point(20, 85)
$form.Controls.Add($inputTextBox)

$generateBtn = New-Object System.Windows.Forms.Button
$generateBtn.Text = "GENERATE HASHES"
$generateBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$generateBtn.Size = New-Object System.Drawing.Size(200, 35)
$generateBtn.Location = New-Object System.Drawing.Point(20, 120)
$generateBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 153, 51)
$generateBtn.ForeColor = [System.Drawing.Color]::White
$generateBtn.FlatStyle = "Flat"
$form.Controls.Add($generateBtn)

$resultsListView = New-Object System.Windows.Forms.ListView
$resultsListView.View = "Details"
$resultsListView.FullRowSelect = $true
$resultsListView.GridLines = $true
$resultsListView.Size = New-Object System.Drawing.Size(760, 280)
$resultsListView.Location = New-Object System.Drawing.Point(20, 170)
$resultsListView.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$resultsListView.ForeColor = [System.Drawing.Color]::White
$form.Controls.Add($resultsListView)

$resultsListView.Columns.Add("Algorithm", 120)
$resultsListView.Columns.Add("Hash", 630)

$generateBtn.Add_Click({
    $resultsListView.Items.Clear()
    $input = $inputTextBox.Text
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($input)
    
    # MD5
    $md5 = [System.Security.Cryptography.MD5]::Create()
    $md5Hash = [BitConverter]::ToString($md5.ComputeHash($bytes)).Replace("-", "").ToLower()
    $item = New-Object System.Windows.Forms.ListViewItem("MD5")
    $item.SubItems.Add($md5Hash)
    $item.ForeColor = [System.Drawing.Color]::Lime
    $resultsListView.Items.Add($item)
    
    # SHA1
    $sha1 = [System.Security.Cryptography.SHA1]::Create()
    $sha1Hash = [BitConverter]::ToString($sha1.ComputeHash($bytes)).Replace("-", "").ToLower()
    $item = New-Object System.Windows.Forms.ListViewItem("SHA1")
    $item.SubItems.Add($sha1Hash)
    $item.ForeColor = [System.Drawing.Color]::Yellow
    $resultsListView.Items.Add($item)
    
    # SHA256
    $sha256 = [System.Security.Cryptography.SHA256]::Create()
    $sha256Hash = [BitConverter]::ToString($sha256.ComputeHash($bytes)).Replace("-", "").ToLower()
    $item = New-Object System.Windows.Forms.ListViewItem("SHA256")
    $item.SubItems.Add($sha256Hash)
    $item.ForeColor = [System.Drawing.Color]::Cyan
    $resultsListView.Items.Add($item)
    
    # SHA512
    $sha512 = [System.Security.Cryptography.SHA512]::Create()
    $sha512Hash = [BitConverter]::ToString($sha512.ComputeHash($bytes)).Replace("-", "").ToLower()
    $item = New-Object System.Windows.Forms.ListViewItem("SHA512")
    $item.SubItems.Add($sha512Hash)
    $item.ForeColor = [System.Drawing.Color]::Magenta
    $resultsListView.Items.Add($item)
})

$form.ShowDialog() | Out-Null
