# 8-07
# Write a Pester test for one of the previous functions
# Test should check if the function actually returns output
# Use 'Describe', 'Context', and 'It' blocks

# Let's say your function is named Get-MySystemInfo.

# Pester test file (e.g., Get-MySystemInfo.Tests.ps1)

Describe "Get-MySystemInfo Function"
{
    Context "When the function is executed"
    {
        It "Should return some output"
        {
            # Arrange: Define input parameters if any (none for this basic test)
            # Act: Execute the function
            $result = Get-MySystemInfo

            # Assert: Check if the result is not null or empty
            $result | Should -Not -BeNullOrEmpty
        }
    }
}


# Notes
# "Describe" groups related tests
# "It" defines a single case
# "Should" the assertion keyword (compares actual vs expected)
# usually saved as *.Test.ps1
<# Example: 
# 8-07.Tests.ps1
Describe "Get-ServiceStatus function" {
    
    It "Should return the Spooler service as Running" {
        $result = Get-Service -Name Spooler
        $result.Status | Should -Be 'Running'
    }

    It "Should return an object with Name and Status properties" {
        $result = Get-Service -Name Spooler
        $result | Should -HaveProperty 'Name'
        $result | Should -HaveProperty 'Status'
    }
}

Invoke-Pester .\8-07.Tests.ps1
Should result in: 
Describing Get-ServiceStatus function
 [+] Should return the Spooler service as Running 88ms
 [+] Should return an object with Name and Status properties 32ms

#>

# Explore Pester docs on GitHub. 
# Learn about assertions like 'Should -Be'
# and 'Should -Not -BeNullOrEmpty'

