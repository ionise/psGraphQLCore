# PSGraphQLCore

A lightweight, API-agnostic PowerShell module providing core functionality for working with GraphQL endpoints.

## Overview

PSGraphQLCore contains general-purpose GraphQL functions that work with any GraphQL API. It provides:

- **Invoke-GraphQL** - Execute GraphQL queries and mutations
- **Connect-GraphQL** - Store a GraphQL endpoint for use across function calls
- **Get-GraphQLSchemaOverview** - List all types and root types from a GraphQL schema
- **Get-GraphQLType** - Introspect a specific GraphQL type's fields and structure
- **Get-GraphQLRootType** - Introspect Query, Mutation, or Subscription root types

## Usage

```powershell
Import-Module ./PSGraphQLCore

# Connect to your GraphQL API
Connect-GraphQL -Uri 'https://api.example.com/graphql'

# Execute a query
$query = @'
query {
  users { id name email }
}
'@

$result = Invoke-GraphQL -Query $query
```

## Reusability

This module is designed to be reused in other projects without dependency on Stash or any specific API implementation. Use it as a foundation for building domain-specific GraphQL PowerShell modules.

### Example: Creating a Custom Module

```powershell
# MyGraphQLAPI/MyGraphQLAPI.psd1
@{
    RequiredModules = @(
        @{ ModuleName = 'PSGraphQLCore'; ModuleVersion = '1.0.0' }
    )
    # ... rest of manifest
}
```

Then in your functions, use `Invoke-GraphQL` and the introspection functions to build domain-specific operations.

## Functions

### Public Functions

#### Connect-GraphQL
Stores the GraphQL endpoint URI in module scope.

```powershell
Connect-GraphQL -Uri 'http://localhost:4000/graphql'
```

#### Invoke-GraphQL
Executes a GraphQL query or mutation against the endpoint.

```powershell
$vars = @{ id = 'user-123' }
$result = Invoke-GraphQL -Query $gql -Variables $vars -Uri $endpoint
```

#### Get-GraphQLSchemaOverview
Lists all types available in a GraphQL schema.

```powershell
$schema = Get-GraphQLSchemaOverview
$schema.Types | Where-Object { $_.name -like '*User*' }
```

#### Get-GraphQLType
Introspects a specific GraphQL type to see its fields.

```powershell
Get-GraphQLType -Name 'User' | Select-Object -ExpandProperty fields
```

#### Get-GraphQLRootType
Introspects Query, Mutation, or Subscription root types.

```powershell
Get-GraphQLRootType -Name 'Query' | Select-Object -ExpandProperty fields
```

## License

Same as parent PSGraphQL module.
