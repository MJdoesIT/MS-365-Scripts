connect-exchangeonline
$path = "C:\Temp\AllMailboxesAndAlias.csv"
$mailboxes = Import-CSV -Path $path
foreach($mailbox in $mailboxes){
    Set-Mailbox -Identity $mailbox.primaryemail -EmailAddresses @{Add=$mailbox.alias}
}