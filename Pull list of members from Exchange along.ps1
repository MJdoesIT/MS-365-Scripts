Pull list of members from Exchange along with access permissions

first, make sure exchange online is installed 


connect-exchangeonline
$path = "C:\temp\All exchange mailboxes and permissions.csv"
$Exmembers = Get-mailbox -ResultSize Unlimited | Get-Mailboxpermission | Select-Object Identity, User, Access Rights
$Export = @()
Foreach ($mailbox in $Exmembers) {
    get-mailboxPermission -Identity $mailbox.Identity | foreach-object {
        $Export +=  new-object PSObject -property @{
            MailBoxName = $mailbox.name
            MailBoxEmail = $mailbox.primarysmtpaddress
            User = $_.User
            AccessRights = $_.AccessRights -join ","
          


        }
    } 
}


$Export | Export-Csv -Path $path -NoTypeInformation




Exchange, SP, Teams, 365 users

access permissions 

