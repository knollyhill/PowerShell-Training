# 8-16
# Script that lists available VM image publishers in your chosen Azure Location

Get-AzVMImagePublisher -Location westus2 | Where-Object -Property PublisherName -like "*microsoft*"

# Pick a publisher and get available offers from them

Get-AzVMImageOffer -Location westus2 -PublisherName microsoftwindowsserver
