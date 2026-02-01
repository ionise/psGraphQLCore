<#
.SYNOPSIS
    Stores a GraphQL endpoint URI in module scope for use by other functions.

.DESCRIPTION
    Connect-GraphQL stores the provided GraphQL endpoint URI in a module-scoped variable.
    This eliminates the need to pass the Uri parameter to every function call.
    Only one endpoint can be stored at a time.

.PARAMETER Uri
    The URI of the GraphQL endpoint (e.g., http://localhost:4000/graphql).

.EXAMPLE
    Connect-GraphQL -Uri 'http://api.example.com/graphql'
#>
function Connect-GraphQL {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Uri
    )

    $script:GraphQLEndpoint = $Uri
    Write-Verbose "GraphQL endpoint set to: $Uri"
}
