# 8-24
# Script that finds all services set to "automatic" startup type currently "stopped"
# exports their names to a CSV

$services = Get-Service | Where-Object { $_.StartType -eq 'Automatic' -and $_.Status -eq 'Stopped' }
$services > "C:\Logs\services.csv"
