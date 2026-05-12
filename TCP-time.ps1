# Fetching time from Google server via HTTPS (TCP 443)
$response = Invoke-WebRequest -Uri "https://www.google.com" -UseBasicParsing
$dateString = $response.Headers["Date"]

# Parsing the date string to local time
$serverTime = [DateTime]::ParseExact($dateString, "r", [System.Globalization.CultureInfo]::InvariantCulture).ToLocalTime()

# Setting the system time (Requires Admin rights)
Set-Date -Date $serverTime
Write-Host "System time successfully synchronized to: $serverTime"
