# Link: https://www.youtube.com/watch?v=sQm4zRvvX58&list=PLlVtbbG169nFq_hR7FcMYg32xsSAObuq8&index=1

# Command prompt used to be used before PS
# There were built in commands (ipconfig.exe)
# Could create bat files and do some basic pipelining (|)
# Example: output of "dir" would result in string list because it doesn't know what each item is
# PowerShell (codename "Monad") provides environment for executing live commands and creating scripts
# Built on .Net framework (.NET Core now to opperate across different OSs)
# Powershell now keeps OBJECTS
# Can now sort output while keeping atribute
dir | sort-object -Descending -Property lastwritetime

# Uses '<verb>-<noun>' commands

# get-chileditem is the same thing as "dir"

# Remote Management is Enabled by Default

# $psversiontable provides version of PS
$PSVersionTable

# Get-Host will give you info on your PS
# You will get different results for Terminal VS VSCode
# This is because they're actually different hosts (PS running in vscode)


# Can install chololatey, this is a package manager to allow you to autoupdate
# "choco outdated" will result in anything that needs updated
# then "choco upgrade powershell-core" would update PS to latest

Write-Output "Hello World"

$name = "Nolan"
Write-Output "Hello $name"
Write-Output "Hello $env:USERNAME"

# Right click on "start" and by default shows Terminal and Terminal Admin. This can be changed via Settings in Windows

# switches ("dir /s" for example) don't work for intrinsic commands. 
# "ipconfig /all" will work with a switch because it's an external executable (ipconfig.exe). 
# dir is just an alias for "get-childitem" that doesn't have a "-s"
# switches would need to be valid for "get-childitem"

# Alias' are your friend, but don't use them when writing scripts

#Tab completion
# Can tab complete, or cylce through different options

# Difference between install-module, update-module, and import-module
# install is used on first use on machine
# update is used to update existing module on the PC to latest version
# Import loads an installed module into your current PS session so commands are avalible

#HELP
# "Get-Help <cmdlet>"" give info on the cmdlet
# -Full, -Detailed, -Examples, -Online, -ShowWindow
Get-Help Get-Process -Examples
# Can also use on modules or nouns
# Get-Command -Module <module>
# Get-Command -Noun <noun>
Get-Command -noun Process
# Can UPDATE Help
Update-Help

get-help