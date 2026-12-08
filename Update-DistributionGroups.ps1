#Update-DistributionGroups
#update the email domain all distribution groups 
#be sure to add aliases 


#install module if needed
Connect-ExchangeOnline
$Path = C:\Temp\Test.csv
$Import = Import-csv -Path $Path
foreach ($dg in $Import) {
        $OldEmail = $dg.ClineEmail 
        $NewEmail = $dg.NecEmail
      Set-DistributionGroup -Identity $OldEmail -primarysmtpaddress $NewEmail 
}
