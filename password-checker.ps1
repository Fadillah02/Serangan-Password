#Requires -Version 5.1
<#
.SYNOPSIS
    Password Strength Checker GUI - Tanpa Install
.DESCRIPTION
    Check kekuatan password
.EXAMPLE
    .\password-checker.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "Password Strength Checker - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(600, 400)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "PASSWORD STRENGTH CHECKER"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Cyan
$titleLabel.Size = New-Object System.Drawing.Size(560, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$passwordLabel = New-Object System.Windows.Forms.Label
$passwordLabel.Text = "Password:"
$passwordLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$passwordLabel.ForeColor = [System.Drawing.Color]::White
$passwordLabel.Size = New-Object System.Drawing.Size(80, 25)
$passwordLabel.Location = New-Object System.Drawing.Point(20, 60)
$form.Controls.Add($passwordLabel)

$passwordTextBox = New-Object System.Windows.Forms.TextBox
$passwordTextBox.Font = New-Object System.Drawing.Font("Segoe UI", 12)
$passwordTextBox.Size = New-Object System.Drawing.Size(400, 30)
$passwordTextBox.Location = New-Object System.Drawing.Point(100, 55)
$passwordTextBox.UseSystemPasswordChar = $true
$form.Controls.Add($passwordTextBox)

$showBtn = New-Object System.Windows.Forms.Button
$showBtn.Text = "Show"
$showBtn.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$showBtn.Size = New-Object System.Drawing.Size(60, 25)
$showBtn.Location = New-Object System.Drawing.Point(510, 58)
$form.Controls.Add($showBtn)

$strengthLabel = New-Object System.Windows.Forms.Label
$strengthLabel.Text = "Strength: -"
$strengthLabel.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
$strengthLabel.ForeColor = [System.Drawing.Color]::White
$strengthLabel.Size = New-Object System.Drawing.Size(560, 40)
$strengthLabel.Location = New-Object System.Drawing.Point(20, 100)
$strengthLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($strengthLabel)

$strengthBar = New-Object System.Windows.Forms.ProgressBar
$strengthBar.Size = New-Object System.Drawing.Size(560, 30)
$strengthBar.Location = New-Object System.Drawing.Point(20, 150)
$strengthBar.Style = "Continuous"
$form.Controls.Add($strengthBar)

$scoreLabel = New-Object System.Windows.Forms.Label
$scoreLabel.Text = "Score: 0/100"
$scoreLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$scoreLabel.ForeColor = [System.Drawing.Color]::White
$scoreLabel.Size = New-Object System.Drawing.Size(560, 25)
$scoreLabel.Location = New-Object System.Drawing.Point(20, 190)
$form.Controls.Add($scoreLabel)

$criteriaListView = New-Object System.Windows.Forms.ListView
$criteriaListView.View = "Details"
$criteriaListView.FullRowSelect = $true
$criteriaListView.GridLines = $true
$criteriaListView.Size = New-Object System.Drawing.Size(560, 150)
$criteriaListView.Location = New-Object System.Drawing.Point(20, 220)
$criteriaListView.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$criteriaListView.ForeColor = [System.Drawing.Color]::White
$form.Controls.Add($criteriaListView)

$criteriaListView.Columns.Add("Criteria", 300)
$criteriaListView.Columns.Add("Status", 100)
$criteriaListView.Columns.Add("Points", 100)

$showBtn.Add_Click({
    $passwordTextBox.UseSystemPasswordChar = -not $passwordTextBox.UseSystemPasswordChar
    $showBtn.Text = if ($passwordTextBox.UseSystemPasswordChar) { "Show" } else { "Hide" }
})

$passwordTextBox.Add_TextChanged({
    $password = $passwordTextBox.Text
    $score = 0
    $criteriaListView.Items.Clear()
    
    # Length check
    $lengthPoints = [Math]::Min($password.Length * 4, 30)
    $lengthStatus = if ($password.Length -ge 8) { "Pass" } else { "Fail" }
    $lengthColor = if ($password.Length -ge 8) { [System.Drawing.Color]::Lime } else { [System.Drawing.Color]::Red }
    $item = New-Object System.Windows.Forms.ListViewItem("Length (8+ characters)")
    $item.SubItems.Add($lengthStatus)
    $item.SubItems.Add("$lengthPoints/30")
    $item.ForeColor = $lengthColor
    $criteriaListView.Items.Add($item)
    $score += $lengthPoints
    
    # Uppercase check
    $hasUpper = $password -cmatch "[A-Z]"
    $upperStatus = if ($hasUpper) { "Pass" } else { "Fail" }
    $upperPoints = if ($hasUpper) { 15 } else { 0 }
    $upperColor = if ($hasUpper) { [System.Drawing.Color]::Lime } else { [System.Drawing.Color]::Red }
    $item = New-Object System.Windows.Forms.ListViewItem("Uppercase letters")
    $item.SubItems.Add($upperStatus)
    $item.SubItems.Add("$upperPoints/15")
    $item.ForeColor = $upperColor
    $criteriaListView.Items.Add($item)
    $score += $upperPoints
    
    # Lowercase check
    $hasLower = $password -cmatch "[a-z]"
    $lowerStatus = if ($hasLower) { "Pass" } else { "Fail" }
    $lowerPoints = if ($hasLower) { 15 } else { 0 }
    $lowerColor = if ($hasLower) { [System.Drawing.Color]::Lime } else { [System.Drawing.Color]::Red }
    $item = New-Object System.Windows.Forms.ListViewItem("Lowercase letters")
    $item.SubItems.Add($lowerStatus)
    $item.SubItems.Add("$lowerPoints/15")
    $item.ForeColor = $lowerColor
    $criteriaListView.Items.Add($item)
    $score += $lowerPoints
    
    # Numbers check
    $hasNumber = $password -match "[0-9]"
    $numberStatus = if ($hasNumber) { "Pass" } else { "Fail" }
    $numberPoints = if ($hasNumber) { 15 } else { 0 }
    $numberColor = if ($hasNumber) { [System.Drawing.Color]::Lime } else { [System.Drawing.Color]::Red }
    $item = New-Object System.Windows.Forms.ListViewItem("Numbers")
    $item.SubItems.Add($numberStatus)
    $item.SubItems.Add("$numberPoints/15")
    $item.ForeColor = $numberColor
    $criteriaListView.Items.Add($item)
    $score += $numberPoints
    
    # Symbols check
    $hasSymbol = $password -match "[!@#$%^&*()_+\-=\[\]{};':""\\|,.<>\/?]"
    $symbolStatus = if ($hasSymbol) { "Pass" } else { "Fail" }
    $symbolPoints = if ($hasSymbol) { 25 } else { 0 }
    $symbolColor = if ($hasSymbol) { [System.Drawing.Color]::Lime } else { [System.Drawing.Color]::Red }
    $item = New-Object System.Windows.Forms.ListViewItem("Special symbols")
    $item.SubItems.Add($symbolStatus)
    $item.SubItems.Add("$symbolPoints/25")
    $item.ForeColor = $symbolColor
    $criteriaListView.Items.Add($item)
    $score += $symbolPoints
    
    # Update strength display
    $strengthBar.Value = $score
    $scoreLabel.Text = "Score: $score/100"
    
    $strength = switch ($score) {
        {$_ -lt 30} { @{Text="VERY WEAK"; Color=[System.Drawing.Color]::Red} }
        {$_ -lt 50} { @{Text="WEAK"; Color=[System.Drawing.Color]::Orange} }
        {$_ -lt 70} { @{Text="MEDIUM"; Color=[System.Drawing.Color]::Yellow} }
        {$_ -lt 90} { @{Text="STRONG"; Color=[System.Drawing.Color]::Lime} }
        default { @{Text="VERY STRONG"; Color=[System.Drawing.Color]::Green} }
    }
    
    $strengthLabel.Text = "Strength: $($strength.Text)"
    $strengthLabel.ForeColor = $strength.Color
    $strengthBar.ForeColor = $strength.Color
})

$form.ShowDialog() | Out-Null
