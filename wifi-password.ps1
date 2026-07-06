#Requires -Version 5.1
<#
.SYNOPSIS
    WiFi Password Viewer GUI
.DESCRIPTION
    Lihat saved WiFi passwords
.EXAMPLE
    .\wifi-password.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "WiFi Password Viewer - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "WIFI PASSWORD VIEWER"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$refreshBtn = New-Object System.Windows.Forms.Button
$refreshBtn.Text = "LOAD PASSWORDS"
$refreshBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$refreshBtn.Size = New-Object System.Drawing.Size(200, 35)
$refreshBtn.Location = New-Object System.Drawing.Point(20, 60)
$refreshBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215)
$refreshBtn.ForeColor = [System.Drawing.Color]::White
$refreshBtn.FlatStyle = "Flat"
$form.Controls.Add($refreshBtn)

$resultsListView = New-Object System.Windows.Forms.ListView
$resultsListView.View = "Details"
$resultsListView.FullRowSelect = $true
$resultsListView.GridLines = $true
$resultsListView.Size = New-Object System.Drawing.Size(760, 470)
$resultsListView.Location = New-Object System.Drawing.Point(20, 110)
$resultsListView.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$resultsListView.ForeColor = [System.Drawing.Color]::White
$form.Controls.Add($resultsListView)

$resultsListView.Columns.Add("SSID", 250)
$resultsListView.Columns.Add("Password", 500)

$refreshBtn.Add_Click({
    $resultsListView.Items.Clear()
    
    try {
        $profiles = netsh wlan show profiles
        
        foreach ($line in $profiles) {
            if ($line -match "All User Profile\s*:\s*(.+)") {
                $ssid = $Matches[1].Trim()
                
                try {
                    $password = netsh wlan show profile name="$ssid" key=clear | Select-String "Key Content" | ForEach-Object { ($_ -split ":")[-1].Trim() }
                    
                    if ($password) {
                        $item = New-Object System.Windows.Forms.ListViewItem($ssid)
                        $item.SubItems.Add($password)
                        $item.ForeColor = [System.Drawing.Color]::Lime
                        $resultsListView.Items.Add($item)
                    }
                } catch {
                    # Skip profiles without password
                }
            }
        }
        
    } catch {
        $item = New-Object System.Windows.Forms.ListViewItem("Error")
        $item.SubItems.Add($_.Exception.Message)
        $item.ForeColor = [System.Drawing.Color]::Red
        $resultsListView.Items.Add($item)
    }
})

$form.ShowDialog() | Out-Null
