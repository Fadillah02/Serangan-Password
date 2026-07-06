#Requires -Version 5.1
<#
.SYNOPSIS
    ALL-IN-ONE Password Tool
.DESCRIPTION
    Gabungan semua fitur password attacks
.EXAMPLE
    .\password-tool.ps1
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "ALL-IN-ONE Password Tool - Cyber Lab"
$form.Size = New-Object System.Drawing.Size(900, 700)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(25, 25, 25)

$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "ALL-IN-ONE PASSWORD TOOL"
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::Yellow
$titleLabel.Size = New-Object System.Drawing.Size(860, 40)
$titleLabel.Location = New-Object System.Drawing.Point(20, 10)
$titleLabel.TextAlign = "MiddleCenter"
$form.Controls.Add($titleLabel)

$tabs = New-Object System.Windows.Forms.TabControl
$tabs.Size = New-Object System.Drawing.Size(860, 620)
$tabs.Location = New-Object System.Drawing.Point(20, 60)
$form.Controls.Add($tabs)

# Tab 1: Hash Cracking
$tab1 = New-Object System.Windows.Forms.TabPage
$tab1.Text = "Hash Cracking"
$tab1.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$tabs.TabPages.Add($tab1)

$hashLabel = New-Object System.Windows.Forms.Label
$hashLabel.Text = "Hash:"
$hashLabel.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$hashLabel.ForeColor = [System.Drawing.Color]::White
$hashLabel.Size = New-Object System.Drawing.Size(50, 25)
$hashLabel.Location = New-Object System.Drawing.Point(10, 10)
$tab1.Controls.Add($hashLabel)

$hashTextBox = New-Object System.Windows.Forms.TextBox
$hashTextBox.Font = New-Object System.Drawing.Font("Consolas", 10)
$hashTextBox.Size = New-Object System.Drawing.Size(500, 25)
$hashTextBox.Location = New-Object System.Drawing.Point(60, 10)
$tab1.Controls.Add($hashTextBox)

$crackBtn = New-Object System.Windows.Forms.Button
$crackBtn.Text = "IDENTIFY"
$crackBtn.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$crackBtn.Size = New-Object System.Drawing.Size(120, 30)
$crackBtn.Location = New-Object System.Drawing.Point(570, 8)
$crackBtn.BackColor = [System.Drawing.Color]::FromArgb(200, 50, 50)
$crackBtn.ForeColor = [System.Drawing.Color]::White
$crackBtn.FlatStyle = "Flat"
$tab1.Controls.Add($crackBtn)

$hashOutput = New-Object System.Windows.Forms.TextBox
$hashOutput.Font = New-Object System.Drawing.Font("Consolas", 9)
$hashOutput.Size = New-Object System.Drawing.Size(830, 490)
$hashOutput.Location = New-Object System.Drawing.Point(10, 45)
$hashOutput.Multiline = $true
$hashOutput.ScrollBars = "Both"
$hashOutput.ReadOnly = $true
$hashOutput.BackColor = [System.Drawing.Color]::FromArgb(0, 0, 0)
$hashOutput.ForeColor = [System.Drawing.Color]::Lime
$tab1.Controls.Add($hashOutput)

# Tab 2: Password Analysis
$tab2 = New-Object System.Windows.Forms.TabPage
$tab2.Text = "Password Analysis"
$tab2.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$tabs.TabPages.Add($tab2)

$passLabel2 = New-Object System.Windows.Forms.Label
$passLabel2.Text = "Password:"
$passLabel2.Font = New-Object System.Drawing.Font("Segoe UI", 10)
$passLabel2.ForeColor = [System.Drawing.Color]::White
$passLabel2.Size = New-Object System.Drawing.Size(70, 25)
$passLabel2.Location = New-Object System.Drawing.Point(10, 10)
$tab2.Controls.Add($passLabel2)

$passTextBox2 = New-Object System.Windows.Forms.TextBox
$passTextBox2.Font = New-Object System.Drawing.Font("Consolas", 10)
$passTextBox2.Size = New-Object System.Drawing.Size(400, 25)
$passTextBox2.Location = New-Object System.Drawing.Point(80, 10)
$passTextBox2.UseSystemPasswordChar = $true
$tab2.Controls.Add($passTextBox2)

$analyzeBtn2 = New-Object System.Windows.Forms.Button
$analyzeBtn2.Text = "ANALYZE"
$analyzeBtn2.Font = New-Object System.Drawing.Font("Segoe UI", 10, [System.Drawing.FontStyle]::Bold)
$analyzeBtn2.Size = New-Object System.Drawing.Size(120, 30)
$analyzeBtn2.Location = New-Object System.Drawing.Point(490, 8)
$analyzeBtn2.BackColor = [System.Drawing.Color]::FromArgb(0, 120, 215)
$analyzeBtn2.ForeColor = [System.Drawing.Color]::White
$analyzeBtn2.FlatStyle = "Flat"
$tab2.Controls.Add($analyzeBtn2)

$passOutput2 = New-Object System.Windows.Forms.TextBox
$passOutput2.Font = New-Object System.Drawing.Font("Consolas", 9)
$passOutput2.Size = New-Object System.Drawing.Size(830, 490)
$passOutput2.Location = New-Object System.Drawing.Point(10, 45)
$passOutput2.Multiline = $true
$passOutput2.ScrollBars = "Both"
$passOutput2.ReadOnly = $true
$passOutput2.BackColor = [System.Drawing.Color]::FromArgb(0, 0, 0)
$passOutput2.ForeColor = [System.Drawing.Color]::Lime
$tab2.Controls.Add($passOutput2)

# Tab 3: Attacks
$tab3 = New-Object System.Windows.Forms.TabPage
$tab3.Text = "Attack Methods"
$tab3.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 30)
$tabs.TabPages.Add($tab3)

$attackOutput = New-Object System.Windows.Forms.TextBox
$attackOutput.Font = New-Object System.Drawing.Font("Consolas", 9)
$attackOutput.Size = New-Object System.Drawing.Size(830, 550)
$attackOutput.Location = New-Object System.Drawing.Point(10, 10)
$attackOutput.Multiline = $true
$attackOutput.ScrollBars = "Both"
$attackOutput.ReadOnly = $true
$attackOutput.BackColor = [System.Drawing.Color]::FromArgb(0, 0, 0)
$attackOutput.ForeColor = [System.Drawing.Color]::Lime
$tab3.Controls.Add($attackOutput)

# Load attack methods
$attackOutput.AppendText("=== PASSWORD ATTACK METHODS ===`r`n`r`n")
$attackOutput.AppendText("1. Brute Force`r`n")
$attackOutput.AppendText("   - Try all combinations`r`n")
$attackOutput.AppendText("   - Slow but thorough`r`n`r`n")
$attackOutput.AppendText("2. Dictionary Attack`r`n")
$attackOutput.AppendText("   - Use wordlist`r`n")
$attackOutput.AppendText("   - Faster than brute force`r`n`r`n")
$attackOutput.AppendText("3. Rainbow Tables`r`n")
$attackOutput.AppendText("   - Precomputed hashes`r`n")
$attackOutput.AppendText("   - Fast lookup`r`n`r`n")
$attackOutput.AppendText("4. Pass the Hash`r`n")
$attackOutput.AppendText("   - Use hash directly`r`n")
$attackOutput.AppendText("   - No cracking needed`r`n`r`n")
$attackOutput.AppendText("5. Kerberoasting`r`n")
$attackOutput.AppendText("   - Request service tickets`r`n")
$attackOutput.AppendText("   - Offline crack`r`n")

$crackBtn.Add_Click({
    $hashOutput.Clear()
    $hash = $hashTextBox.Text
    $hashOutput.AppendText("=== HASH IDENTIFICATION ===`r`n`r`n")
    $hashOutput.AppendText("Hash: $hash`r`n`r`n")
    
    if ($hash.Length -eq 32) {
        $hashOutput.AppendText("Type: MD5`r`n")
        $hashOutput.AppendText("Crack with: hashcat -m 0`r`n")
    } elseif ($hash.Length -eq 40) {
        $hashOutput.AppendText("Type: SHA1`r`n")
        $hashOutput.AppendText("Crack with: hashcat -m 100`r`n")
    } elseif ($hash.Length -eq 64) {
        $hashOutput.AppendText("Type: SHA256`r`n")
        $hashOutput.AppendText("Crack with: hashcat -m 1400`r`n")
    } elseif ($hash.Length -eq 96) {
        $hashOutput.AppendText("Type: SHA384`r`n")
    } elseif ($hash.Length -eq 128) {
        $hashOutput.AppendText("Type: SHA512`r`n")
    } elseif ($hash -match "^\$2[aby]\$") {
        $hashOutput.AppendText("Type: bcrypt`r`n")
    } elseif ($hash -match "^\$6\$") {
        $hashOutput.AppendText("Type: SHA512 (Linux)`r`n")
    } elseif ($hash -match "^\$5\$") {
        $hashOutput.AppendText("Type: SHA256 (Linux)`r`n")
    }
})

$analyzeBtn2.Add_Click({
    $passOutput2.Clear()
    $pass = $passTextBox2.Text
    
    $score = 0
    $passOutput2.AppendText("=== PASSWORD ANALYSIS ===`r`n`r`n")
    $passOutput2.AppendText("Length: $($pass.Length)`r`n`r`n")
    
    if ($pass.Length -ge 8) { $score++; $passOutput2.AppendText("[+] Length OK (>=8)`r`n") }
    else { $passOutput2.AppendText("[-] Too short`r`n") }
    
    if ($pass -cmatch "[A-Z]") { $score++; $passOutput2.AppendText("[+] Has uppercase`r`n") }
    else { $passOutput2.AppendText("[-] No uppercase`r`n") }
    
    if ($pass -cmatch "[a-z]") { $score++; $passOutput2.AppendText("[+] Has lowercase`r`n") }
    else { $passOutput2.AppendText("[-] No lowercase`r`n") }
    
    if ($pass -match "[0-9]") { $score++; $passOutput2.AppendText("[+] Has numbers`r`n") }
    else { $passOutput2.AppendText("[-] No numbers`r`n") }
    
    if ($pass -match "[^a-zA-Z0-9]") { $score++; $passOutput2.AppendText("[+] Has special chars`r`n") }
    else { $passOutput2.AppendText("[-] No special chars`r`n") }
    
    $passOutput2.AppendText("`r`nScore: $score/5`r`n")
})

$form.ShowDialog() | Out-Null
