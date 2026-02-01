@{
    RootModule            = 'PSGraphQLCore.psm1'
    ModuleVersion         = '1.0.0'
    GUID                  = '8a7f3c9e-2b41-4d8f-9c6a-1e5b7d3a8f2c'
    Author                = 'David Alderman'
    Description           = 'API-agnostic GraphQL functions for querying and schema introspection'
    PowerShellVersion     = '5.1'
    CompatiblePSEditions  = @('Desktop', 'Core')
    FunctionsToExport     = @(
        'Connect-GraphQL'
        'Get-GraphQLRootType'
        'Get-GraphQLSchemaOverview'
        'Get-GraphQLType'
        'Invoke-GraphQL'
    )
    PrivateFunctionPrefix = ''
    VariablesToExport     = @()
    AliasesToExport       = @()
}
