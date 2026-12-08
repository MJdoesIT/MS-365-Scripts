connect-exchangeonline
$path = "C:\Temp\AllMailboxesAndAlias.csv"
$AllMBs = get-EXOMailbox -ResultSize Unlimited -Properties EmailAddresses
$Export = @()
ForEach ($mailbox in $AllMBs) {

    $aliases = $mailbox.EmailAddresses

        ForEach ($alias in $aliases) {

            $Export += new-object PSObject -property @{
            mailboxname = $mailbox.DisplayName
            primaryemail = $mailbox.primarysmtpaddress
            mailboxtype = $mailbox.RecipientTypeDetails
            Alias = $alias
         }
  
    }
}

$Export | Format-Table -AutoSize
#$Export | Export-Csv -Path $path -NoTypeInformation #Tested 

