#Change UPN on Tenant to onmicrosft email 



Connect-MgGraph -Scopes "User.ReadWrite.All"

$NewDomain = "enter domain name.onmicrosoft.com"

Get-MgUser -All | ForEach-Object {

    $email = $_.UserPrincipalName
    $newEmail = ($email.split("@")[0]) + $NewDomain

    #update-mguser -userID $_.id -UserPrincipalName $newEmail -mail $newEmail

    Write-Host "$($_.UserPrincipalName) -> $newEmail"
}

connect-exchangeonline 

$DL = get-distributionGroup

foreach($group in $DL){
    $email = $group.UserPrincipalName
    $newEmail = ($email.split("@")[0]) + $NewDomain
    set-distributiongroup -identity $group.PrimarySmtpAddress -PrimarySmtpAddress $newEmail
}

$mailboxes = get-mailbox -recipienttypedetail SharedMailbox

foreach($mailbox in $mailboxes){
    $email = $mailbox.UserPrincipalName
    $newEmail = ($email.split("@")[0]) + $NewDomain
    set-mailbox -identity $mailbox.PrimarySmtpAddress -PrimarySmtpAddress $newEmail
}

