#Requires -Version 5.1
<#
.SYNOPSIS
    Registry Editor GUI - Tanpa Install
.DESCRIPTION
    Browse dan edit Windows Registry dengan GUI
.EXAMPLE
    .\registry-editor.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Create form
$form = New-Object System.Windows.Forms.Form
$form.Text = "Registry Editor - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(900, 650)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

# Title
$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "REGISTRY EDITOR"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(860, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

# Current path
$pathGroupBox = New-Object System.Windows.Forms.GroupBox
$pathGroupBox.Text = "CURRENT PATH"
$pathGroupBox.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$pathGroupBox.ForeColor = [System.Drawing.Color]::White
$pathGroupBox.Size = New-Object System.Drawing.Size(860, 60)
$pathGroupBox.Location = New-Object System.Drawing.Point(20, 60)
$form.Controls.Add($pathGroupBox)

$pathTextBox = New-Object System.Windows.Forms.TextBox
$pathTextBox.Font = New-Object System.Drawing.Font("Consolas", 10)
$pathTextBox.Size = New-Object System.Drawing.Size(840, 25)
$pathTextBox.Location = New-Object System.Drawing.Point(10, 25)
$pathTextBox.Text = "HKLM:\SOFTWARE"
$pathGroupBox.Controls.Add($pathTextBox)

# TreeView for registry
$treeView = New-Object System.Windows.Forms.TreeView
$treeView.Font = New-Object System.Drawing.Font("Consolas", 10)
$treeView.Size = New-Object System.Drawing.Size(250, 400)
$treeView.Location = New-Object System.Drawing.Point(20, 130)
$treeView.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$treeView.ForeColor = [System.Drawing.Color]::White
$treeView.PathSeparator = "\"
$form.Controls.Add($treeView)

# ListView for values
$valuesListView = New-Object System.Windows.Forms.ListView
$valuesListView.View = "Details"
$valuesListView.FullRowSelect = $true
$valuesListView.GridLines = $true
$valuesListView.Size = New-Object System.Drawing.Size(590, 400)
$valuesListView.Location = New-Object System.Drawing.Point(280, 130)
$valuesListView.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$valuesListView.ForeColor = [System.Drawing.Color]::White
$form.Controls.Add($valuesListView)

# Add columns
$valuesListView.Columns.Add("Name", 200)
$valuesListView.Columns.Add("Type", 120)
$valuesListView.Columns.Add("Data", 260)

# Navigate button
$navigateBtn = New-Object System.Windows.Forms.Button
$navigateBtn.Text = "GO"
$navigateBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$navigateBtn.Size = New-Object System.Drawing.Size(80, 25)
$navigateBtn.Location = New-Object System.Drawing.Point(20, 540)
$navigateBtn.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215)
$navigateBtn.ForeColor = [System.Drawing.Color]::White
$navigateBtn.FlatStyle = "Flat"
$form.Controls.Add($navigateBtn)

# Up button
$upBtn = New-Object System.Windows.Forms.Button
$upBtn.Text = "UP"
$upBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$upBtn.Size = New-Object System.Drawing.Size(80, 25)
$upBtn.Location = New-Object System.Drawing.Point(110, 540)
$upBtn.BackColor = [System.Drawing.Color]::FromArgb(100, 100, 100)
$upBtn.ForeColor = [System.Drawing.Color]::White
$upBtn.FlatStyle = "Flat"
$form.Controls.Add($upBtn)

# Status
$statusLabel = New-Object System.Windows.Forms.Label
$statusLabel.Text = "Ready"
$statusLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$statusLabel.ForeColor = [System.Drawing.Color]::Gray
$statusLabel.Size = New-Object System.Drawing.Size(680, 25)
$statusLabel.Location = New-Object System.Drawing.Point(200, 540)
$form.Controls.Add($statusLabel)

# Load registry keys
function Load-RegistryKeys {
    param([string]$Path)
    
    $treeView.Nodes.Clear()
    
    # Add root nodes
    $roots = @("HKEY_CLASSES_ROOT", "HKEY_CURRENT_USER", "HKEY_LOCAL_MACHINE", "HKEY_USERS", "HKEY_CURRENT_CONFIG")
    
    foreach ($root in $roots) {
        $node = New-Object System.Windows.Forms.TreeNode($root)
        $node.Tag = "Registry::\$root"
        $treeView.Nodes.Add($node)
        Add-ChildNodes -Node $node -Path "Registry::\$root"
    }
}

function Add-ChildNodes {
    param([System.Windows.Forms.TreeNode]$Node, [string]$Path)
    
    try {
        $subKeys = Get-ChildItem -Path $Path -ErrorAction SilentlyContinue | Select-Object -First 10
        
        foreach ($subKey in $subKeys) {
            $childNode = New-Object System.Windows.Forms.TreeNode($subKey.PSChildName)
            $childNode.Tag = $subKey.PSPath
            $Node.Nodes.Add($childNode)
            
            # Add dummy node for lazy loading
            $dummyNode = New-Object System.Windows.Forms.TreeNode("Loading...")
            $dummyNode.Tag = "dummy"
            $childNode.Nodes.Add($dummyNode)
        }
    } catch {
        # Silently continue
    }
}

function Load-RegistryValues {
    param([string]$Path)
    
    $valuesListView.Items.Clear()
    
    try {
        $values = Get-ItemProperty -Path $Path -ErrorAction SilentlyContinue
        
        foreach ($value in $values.PSObject.Properties) {
            if ($value.Name -notlike "PS*") {
                $item = New-Object System.Windows.Forms.ListViewItem($value.Name)
                $item.SubItems.Add($value.TypeOfValue)
                $item.SubItems.Add($value.Value.ToString())
                $valuesListView.Items.Add($item)
            }
        }
        
        $statusLabel.Text = "Loaded $($valuesListView.Items.Count) values"
    } catch {
        $statusLabel.Text = "Error loading values"
    }
}

# TreeView expand
$treeView.Add_BeforeExpand({
    $node = $_.Node
    
    # Remove dummy node
    if ($node.Nodes.Count -eq 1 -and $node.Nodes[0].Tag -eq "dummy") {
        $node.Nodes.Clear()
        Add-ChildNodes -Node $node -Path $node.Tag
    }
})

# TreeView select
$treeView.Add_AfterSelect({
    $node = $_.Node
    $pathTextBox.Text = $node.Tag
    Load-RegistryValues -Path $node.Tag
})

# Navigate button
$navigateBtn.Add_Click({
    $path = $pathTextBox.Text
    if (Test-Path $path) {
        Load-RegistryValues -Path $path
        $statusLabel.Text = "Navigated to: $path"
    } else {
        [System.Windows.Forms.MessageBox]::Show("Path not found!", "Error", "OK", "Error")
    }
})

# Up button
$upBtn.Add_Click({
    $currentPath = $pathTextBox.Text
    $parentPath = Split-Path $currentPath -Parent
    
    if ($parentPath) {
        $pathTextBox.Text = $parentPath
        Load-RegistryValues -Path $parentPath
    }
})

# Initialize
Load-RegistryKeys

# Show form
$form.ShowDialog() | Out-Null
