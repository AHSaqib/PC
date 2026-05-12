@echo off
echo Synchronizing time via HTTP...

powershell -NoProfile -Command "$response = Invoke-WebRequest -Uri 'https://www.google.com' -UseBasicParsing; $dateString = $response.Headers['Date']; $serverTime = [DateTime]::ParseExact($dateString, 'r', [System.Globalization.CultureInfo]::InvariantCulture).ToLocalTime(); Set-Date -Date $serverTime; Write-Host 'System time successfully synchronized to: $serverTime'"

pause
