param(
	[Parameter(Mandatory=$True)]$clientId,
	[Parameter(Mandatory=$True)]$clientSecret,
	[Parameter(Mandatory=$True)]$authEndpoint
)

$secrets = @{"clientId" = $cliendId; "clientSecret" = $clientSecret; "authEndpoint" = $authEndpoint }

$secrets |Convertto-json|Out-File -Encoding ASCII "$PSScriptRoot\secrets.json"
