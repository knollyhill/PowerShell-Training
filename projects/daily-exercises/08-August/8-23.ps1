# 8-23
# Script that gets the 10 most recent "error" entries for the system event log

get-winevent -FilterHashtable @{LogName = 'System'; Level = 2 } -MaxEvents 10
