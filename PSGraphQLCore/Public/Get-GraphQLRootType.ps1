<#
.SYNOPSIS
    Retrieves fields for a GraphQL root type.

.DESCRIPTION
    Get-GraphQLRootType returns the fields and arguments for a root type (Query, Mutation, Subscription).

.PARAMETER Uri
    The URI of the GraphQL endpoint. Optional if Connect-GraphQL was used.

.PARAMETER Name
    The root type name to inspect. Default is "Query".

.PARAMETER Headers
    Optional hashtable of HTTP headers to include in the request (e.g., authentication headers).

.EXAMPLE
    Get-GraphQLRootType -Name 'Query'

.EXAMPLE
    Get-GraphQLRootType -Name 'Mutation'
#>
function Get-GraphQLRootType {
    [CmdletBinding()]
    param(
        [Parameter()]
        [string]$Uri,

        [Parameter()]
        [ValidateSet('Query', 'Mutation', 'Subscription')]
        [string]$Name = 'Query',

        [Parameter()]
        [hashtable]$Headers
    )

    $Uri = Resolve-StashEndpoint -Uri $Uri

    $query = @'
query RootTypeFields($name: String!) {
  __type(name: $name) {
    name
    kind
    fields {
      name
      description
      args {
        name
        description
        type { kind name ofType { kind name ofType { kind name } } }
        defaultValue
      }
      type { kind name ofType { kind name ofType { kind name } } }
      isDeprecated
      deprecationReason
    }
  }
}
'@

    $variables = @{ name = $Name }
    $result = Invoke-GraphQL -Uri $Uri -Query $query -Variables $variables -Headers $Headers
    $result.data.__type
}
