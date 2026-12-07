# Tax Calculator

A lightweight Windows desktop app for calculating sales tax and the total price. It is built with Windows PowerShell and Windows Forms and does not require third-party packages.

## Features

- Enter an original price and tax rate.
- Calculate the tax amount and total price.
- Uses the computer's regional currency format.
- Includes a launcher that works regardless of the current working directory.

## Requirements

- Windows
- Windows PowerShell 5.1 or later

## Run

Download or clone this repository, then double-click `TaxCalculator.bat`.

You can also run the PowerShell script directly:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -STA -File .\TaxCalculator.ps1
```

The default tax rate is 8.25%; change it in the app before calculating if needed. Enter the price and rate as numbers supported by your Windows regional settings.

## Desktop shortcut

Create a shortcut to `TaxCalculator.bat`. The launcher locates `TaxCalculator.ps1` in the same folder, so the shortcut's **Start in** setting does not need to be configured. Keep both files together. The PowerShell console starts minimized while the calculator runs and can be restored from the taskbar if needed.

## License

No license is included yet. Add a license before distributing or reusing this project publicly.
