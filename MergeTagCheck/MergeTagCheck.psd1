@{
RootModule = 'MergeTagCheck.psm1'
ModuleVersion = '1.0.0'
GUID = '8c1e5a72-4d09-4b36-a6f3-2e9b07d4c581'
Author = 'OneGTMLab'
CompanyName = 'OneGTMLab'
Copyright = '(c) 2026 OneGTMLab. MIT licensed.'
Description = 'Check a text template with {{ merge_tags }} against a CSV before you send: which tags have no column, how many rows leave a tag blank, and how many rows are ready. Offline.'
PowerShellVersion = '5.1'
FunctionsToExport = 'Test-MergeTag'
CmdletsToExport = @()
VariablesToExport = @()
AliasesToExport = @()
PrivateData = @{
    PSData = @{
        Tags = 'merge-tags', 'personalization', 'hyper-personalization', 'outbound', 'csv', 'gtm', 'onegtmlab'
        LicenseUri = 'https://github.com/jaizendra-netizen/merge-tag-check-powershell/blob/main/LICENSE'
        ProjectUri = 'https://www.onegtmlab.dev/glossary/hyper-personalization'
        ReleaseNotes = 'First release.'
    }
}
}
