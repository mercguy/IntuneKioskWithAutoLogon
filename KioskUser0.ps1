$RegPath = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon"

$KioskUser = "kioskUser0"

Set-ItemProperty -Path $RegPath -Name "AutoAdminLogon" -Value "1" -Type String
Set-ItemProperty -Path $RegPath -Name "DefaultUserName" -Value $KioskUser -Type String
Set-ItemProperty -Path $RegPath -Name "DefaultDomainName" -Value "." -Type String

Start-Sleep -Seconds 10

shutdown.exe /r /t 30 /c "Restart required to complete kiosk auto-logon configuration"