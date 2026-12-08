#Update-UPN

Connect-MgGraph -Scopes User.ReadWrite.All

$Exclude = @(
    insert email",
"insert email"
)

Get-MgUser -All |
Where-Object {
    $_.UserPrincipalName -like "*@name of domain" -and
    $_.UserPrincipalName -notin $Exclude
    } |
    ForEach-Object {
        $NewUPN = $_.UserPrincipalName -replace "@name of domain\.com$", "name of domain"
        Update-MgUser -UserId $_.Id -UserPrincipalName $NewUPN
        Write-Host "$($_.UserPrincipalName) -> $NewUPN"
        }