<#
.SYNOPSIS
    Lists GraphQL root types and schema types.

.DESCRIPTION
    Get-GraphQLSchemaOverview queries the schema to return the root types (query/mutation/subscription)
    and a list of all available types.

.PARAMETER Uri
    The URI of the GraphQL endpoint. Optional if Connect-GraphQL was used.

.PARAMETER Headers
    Optional hashtable of HTTP headers to include in the request (e.g., authentication headers).

.PARAMETER TypeName
    Optional wildcard pattern to filter type names (e.g., "Customer*" or "*Input").

.EXAMPLE
    Get-GraphQLSchemaOverview -Uri 'http://localhost:4000/graphql'

.EXAMPLE
    Get-GraphQLSchemaOverview -TypeName '*Customer*'
#>
function Get-GraphQLSchemaOverview {
    [CmdletBinding()]
    param(
        [Parameter()]
        [string]$Uri,

        [Parameter()]
        [hashtable]$Headers,

        [Parameter()]
        [string]$TypeName
    )

    $Uri = Resolve-StashEndpoint -Uri $Uri

    $query = @'
query SchemaOverview {
  __schema {
    queryType { name }
    mutationType { name }
    subscriptionType { name }
    types { name kind description }
  }
}
'@

    $result = Invoke-GraphQL -Uri $Uri -Query $query -Headers $Headers
    $schema = $result.data.__schema

    $types = $schema.types
    if ($PSBoundParameters.ContainsKey('TypeName') -and $TypeName) {
        $types = $types | Where-Object { $_.name -like $TypeName }
    }

    [pscustomobject]@{
        QueryType        = $schema.queryType.name
        MutationType     = $schema.mutationType.name
        SubscriptionType = $schema.subscriptionType.name
        Types            = $types | Sort-Object name
    }
}
