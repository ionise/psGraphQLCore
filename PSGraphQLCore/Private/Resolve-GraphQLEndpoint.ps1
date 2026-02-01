<#
.SYNOPSIS
    Resolves the GraphQL endpoint URI.

.DESCRIPTION
    Resolves the GraphQL endpoint URI from either the Uri parameter or the stored module-scoped variable.
    Throws an error if neither is provided.

.PARAMETER Uri
    Optional URI parameter. If provided, this takes precedence.

.EXAMPLE
    Resolve-GraphQLEndpoint -Uri 'http://api.example.com/graphql'
#>
function Resolve-GraphQLEndpoint {
    [CmdletBinding()]
    param(
        [Parameter()]
        [string]$Uri
    )

    if ($Uri) {
        return $Uri
    }

    if ($script:GraphQLEndpoint) {
        return $script:GraphQLEndpoint
    }

    throw "GraphQL endpoint not specified. Use -Uri parameter or call Connect-GraphQL first."
}
