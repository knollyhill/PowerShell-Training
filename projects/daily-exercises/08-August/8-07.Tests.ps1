Describe "Get-ServiceStatus function" {
    
    It "Should return the Spooler service as Running" {
        $result = Get-Service -Name Spooler
        $result.Status | Should -HaveProperty 'Running'
    }

    It "Should return an object with Name and Status properties" {
        $result = Get-Service -Name Spooler
        $result | Should -HaveProperty 'Name'
        $result | Should -HaveProperty 'Status'
    }
}