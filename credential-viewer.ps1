#Requires -Version 5.1
<#
.SYNOPSIS
    Credential Viewer GUI
.DESCRIPTION
    Lihat stored credentials
.EXAMPLE
    .\credential-viewer.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Credential Viewer - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(800, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "CREDENTIAL VIEWER"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(760, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$loadBtn = New-Object System.Windows.Forms.Button
$loadBtn.Text = "LOAD CREDENTIALS"
$loadBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$loadBtn.Size = New-Object System.Drawing.Size(200, 35)
$loadBtn.Location = New-Object System.Drawing.Point(20, 60)
$loadBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215)
$loadBtn.ForeColor = [System.Drawing.Color]::White
$loadBtn.FlatStyle = "Flat"
$form.Controls.Add($loadBtn)

$resultsListView = New-Object System.Windows.Forms.ListView
$resultsListView.View = "Details"
$resultsListView.FullRowSelect = $true
$resultsListView.GridLines = $true
$resultsListView.Size = New-Object System.Drawing.Size(760, 470)
$resultsListView.Location = New-Object System.Drawing.Point(20, 110)
$resultsListView.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$resultsListView.ForeColor = [System.Drawing.Color]::White
$form.Controls.Add($resultsListView)

$resultsListView.Columns.Add("Target", 250)
$resultsListView.Columns.Add("Username", 250)
$resultsListView.Columns.Add("Type", 250)

$loadBtn.Add_Click({
    $resultsListView.Items.Clear()
    
    try {
        $credentials = cmdkey /list
        
        $currentTarget = ""
        $currentUsername = ""
        $currentType = ""
        
        foreach ($line in $credentials) {
            if ($line -match "Target:\s*(.+)") {
                $currentTarget = $Matches[1].Trim()
            }
            elseif ($line -match "User Name:\s*(.+)") {
                $currentUsername = $Matches[1].Trim()
            }
            elseif ($line -match "Type:\s*(.+)") {
                $currentType = $Matches[1].Trim()
                
                if ($currentTarget) {
                    $item = New-Object System.Windows.Forms.ListViewItem($currentTarget)
                    $item.SubItems.Add($currentUsername)
                    $item.SubItems.Add($currentType)
                    $item.ForeColor = [System.Drawing.Color]::Lime
                    $resultsListView.Items.Add($item)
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
