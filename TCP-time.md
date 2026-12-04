# For Windows
```
# Fetching time from Google server via HTTPS (TCP 443)
$response = Invoke-WebRequest -Uri "https://www.google.com" -UseBasicParsing
$dateString = $response.Headers["Date"]

# Parsing the date string to local time
$serverTime = [DateTime]::ParseExact($dateString, "r", [System.Globalization.CultureInfo]::InvariantCulture).ToLocalTime()

# Setting the system time (Requires Admin rights)
Set-Date -Date $serverTime
Write-Host "System time successfully synchronized to: $serverTime"
```

# For Linux
```
DATE=$(curl -fsSI --max-time 15 \
  -H 'Cache-Control: no-cache' \
  -H 'Pragma: no-cache' \
  "https://www.google.com/?nocache=$(cat /proc/sys/kernel/random/uuid)" |
  grep -i '^date:' | head -n 1 | cut -d' ' -f2- | tr -d '\r')

if [ -z "$DATE" ]; then
    echo "ERROR: Could not fetch Google's time. Clock unchanged."
    exit 1
fi

echo "Google server time (UTC): $DATE"

if ! date -u -d "$DATE" >/dev/null 2>&1; then
    echo "ERROR: Invalid server timestamp."
    exit 1
fi

sudo timedatectl set-ntp false
sudo date -u -s "$DATE"
sudo timedatectl set-timezone Asia/Karachi

echo "Successfully synchronized:"
date
```
