Write-Host "[+] Iniciando.."

$regPath = "HKCU:\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}"

if (!(Test-Path $regPath)) {
    New-Item -Path $regPath -Force | Out-Null
}

New-Item -Path "$regPath\InprocServer32" -Force | Out-Null
Set-ItemProperty -Path "$regPath\InprocServer32" -Name "(Default)" -Value ""

Write-Host "[+] Reiniciando Explorer..."
Stop-Process -Name explorer -Force
Start-Process explorer.exe
pause
