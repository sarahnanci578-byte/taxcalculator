Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Create Main Window
$form = New-Object System.Windows.Forms.Form
$form.Text = "Sales Tax Calculator"
$form.Size = New-Object System.Drawing.Size(340, 260)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.Font = New-Object System.Drawing.Font("Segoe UI", 10)

# Price Input
$lblPrice = New-Object System.Windows.Forms.Label
$lblPrice.Text = "Original Price ($):"
$lblPrice.Location = New-Object System.Drawing.Point(20, 20)
$lblPrice.AutoSize = $true
$form.Controls.Add($lblPrice)

$txtPrice = New-Object System.Windows.Forms.TextBox
$txtPrice.Location = New-Object System.Drawing.Point(160, 17)
$txtPrice.Width = 140
$form.Controls.Add($txtPrice)

# Tax Rate Input
$lblRate = New-Object System.Windows.Forms.Label
$lblRate.Text = "Tax Rate (%):"
$lblRate.Location = New-Object System.Drawing.Point(20, 55)
$lblRate.AutoSize = $true
$form.Controls.Add($lblRate)

$txtRate = New-Object System.Windows.Forms.TextBox
$txtRate.Text = "8.25"
$txtRate.Location = New-Object System.Drawing.Point(160, 52)
$txtRate.Width = 140
$form.Controls.Add($txtRate)

# Calculate Button
$btnCalc = New-Object System.Windows.Forms.Button
$btnCalc.Text = "Calculate"
$btnCalc.Location = New-Object System.Drawing.Point(20, 95)
$btnCalc.Size = New-Object System.Drawing.Size(280, 32)
$form.Controls.Add($btnCalc)

# Results Labels
$lblTaxResult = New-Object System.Windows.Forms.Label
$lblTaxResult.Text = "Tax Amount: $0.00"
$lblTaxResult.Location = New-Object System.Drawing.Point(20, 145)
$lblTaxResult.AutoSize = $true
$form.Controls.Add($lblTaxResult)

$lblTotalResult = New-Object System.Windows.Forms.Label
$lblTotalResult.Text = "Total Price: $0.00"
$lblTotalResult.Font = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold)
$lblTotalResult.Location = New-Object System.Drawing.Point(20, 175)
$lblTotalResult.AutoSize = $true
$form.Controls.Add($lblTotalResult)

# Calculation Logic
$calculate = {
    $price = 0.0
    $rate = 0.0
    if ([double]::TryParse($txtPrice.Text, [ref]$price) -and [double]::TryParse($txtRate.Text, [ref]$rate)) {
        $tax = [Math]::Round($price * ($rate / 100), 2, [MidpointRounding]::AwayFromZero)
        $total = $price + $tax
        $lblTaxResult.Text = "Tax Amount: $($tax.ToString('C2'))"
        $lblTotalResult.Text = "Total Price: $($total.ToString('C2'))"
    } else {
        [System.Windows.Forms.MessageBox]::Show("Please enter valid numbers for price and tax rate.", "Invalid Input")
    }
}

$btnCalc.Add_Click($calculate)
$form.AcceptButton = $btnCalc  # Allows pressing Enter to calculate

# Show Window
[void]$form.ShowDialog()
