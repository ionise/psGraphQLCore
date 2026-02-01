<#
.SYNOPSIS
    Sends a GraphQL query or mutation to the specified GraphQL endpoint.

.DESCRIPTION
    Invoke-GraphQL is the base function that executes GraphQL requests against a GraphQL API.
    It handles JSON serialization, HTTP POST requests, and error handling for GraphQL operations.

.PARAMETER Uri
    The URI of the GraphQL endpoint.

.PARAMETER Query
    The GraphQL query or mutation string to execute.

.PARAMETER Variables
    A hashtable of variables to pass to the GraphQL query. Keys should match variable names in the query.

.PARAMETER Headers
    Optional hashtable of HTTP headers to include in the request (e.g., authentication headers).

.EXAMPLE
    $query = 'query { user(id: "123") { name email } }'
    Invoke-GraphQL -Uri 'https://api.example.com/graphql' -Query $query

.EXAMPLE
    $query = 'query FindUser(\$userId: ID!) { user(id: \$userId) { name email } }'
    $variables = @{ userId = '123' }
    $headers = @{ Authorization = 'Bearer token123' }
    Invoke-GraphQL -Uri 'https://api.example.com/graphql' -Query $query -Variables $variables -Headers $headers
#>
function Invoke-GraphQL {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Uri,

        [Parameter(Mandatory)]
        [string]$Query,

        [Parameter()]
        [hashtable]$Variables,

        [Parameter()]
        [hashtable]$Headers,

        [Parameter()]
        [switch]$ShowRequest
    )

    $body = @{
        query     = $Query
        variables = $Variables
    } | ConvertTo-Json -Depth 10

    if ($ShowRequest) {
        Write-Host "=== REQUEST BODY ===" -ForegroundColor Cyan
        Write-Host $body -ForegroundColor Cyan
        Write-Host "===================" -ForegroundColor Cyan
    }

    $params = @{
        Uri         = $Uri
        Method      = 'POST'
        Body        = $body
        ContentType = 'application/json'
        ErrorAction = 'Stop'
    }

    if ($Headers) {
        $params.Headers = $Headers
    }

    try {
        Invoke-RestMethod @params
    }
    catch {
        $errorMessage = $_.Exception.Message
        $statusCode = $_.Exception.Response.StatusCode.Value
        $responseBody = $null
        
        # Try to read the response body
        try {
            if ($_.ErrorDetails.Message) {
                $responseBody = $_.ErrorDetails.Message
            }
            elseif ($_.Exception.Response) {
                $stream = $_.Exception.Response.GetResponseStream()
                $stream.Position = 0
                $reader = New-Object System.IO.StreamReader($stream)
                $responseBody = $reader.ReadToEnd()
                $reader.Dispose()
            }
        }
        catch {
            # If extraction fails, continue without it
        }
        
        $errorOutput = "GraphQL request failed with status code: $statusCode`n"
        
        if ($responseBody) {
            $errorOutput += "Response Body:`n$responseBody"
        }
        else {
            $errorOutput += $errorMessage
        }
        
        throw $errorOutput
    }
}
