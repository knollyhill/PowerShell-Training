# 8-22
# Script that accepts a RG name and location as parameters
# Then creates a RG and VNet inside it

$RgName = Write-Host "What would you like the Resource Group name to be?"
$Location = Write-Host "What Location would you like the RG to be in?"
$VnetName = Write-Host "What would you like the VNet name to be?"

function New-VNet {
    param (
        [string]$RgName,
        [string]$Location,
        [string]$VnetName
    )

    new-azresourcegroup -Name $RgName -Location $Location
    # Creating Vnet with example address space of 10.100.0.0/16
    New-AzVirtualNetwork -Name $VnetName -Location $Location -ResourceGroupName $RgName -AddressPrefix "10.100.0.0/16"

}

Connect-AzAccount -UseDeviceAuthentication

New-VNet -RgName $RgName -Location $Location -VnetName $VnetName

Disconnect-AzAccount
