<#
.SYNOPSIS
    Retrieves details for a specific GraphQL type.

.DESCRIPTION
    Get-GraphQLType uses schema introspection to retrieve detailed information about a type,
    including fields, input fields, enum values, interfaces, and possible types.

.PARAMETER Uri
    The URI of the GraphQL endpoint. Optional if Connect-GraphQL was used.

.PARAMETER Name
    The name of the GraphQL type to retrieve.

.PARAMETER Headers
    Optional hashtable of HTTP headers to include in the request (e.g., authentication headers).

.EXAMPLE
    Get-GraphQLType -Name 'Customer'

.EXAMPLE
    Get-GraphQLType -Name 'CustomerCreateInput'
#>
function Get-GraphQLType {
    [CmdletBinding()]
    param(
        [Parameter()]
        [string]$Uri,

        [Parameter(Mandatory)]
        [string]$Name,

        [Parameter()]
        [hashtable]$Headers
    )

    $Uri = Resolve-StashEndpoint -Uri $Uri

    $query = @'
query TypeDetails($name: String!) {
  __type(name: $name) {
    name
    kind
    description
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
    inputFields {
      name
      description
      type { kind name ofType { kind name ofType { kind name } } }
      defaultValue
    }
    interfaces { name kind }
    enumValues { name description isDeprecated deprecationReason }
    possibleTypes { name kind }
  }
}
'@

    $variables = @{ name = $Name }
    $result = Invoke-GraphQL -Uri $Uri -Query $query -Variables $variables -Headers $Headers
    $result.data.__type
}
