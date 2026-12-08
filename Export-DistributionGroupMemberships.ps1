Export-DistributionGroupMemberships




connect-exchangeonline
$path = "C:\temp\All distro list and members.csv"
$AllDLs = Get-Distributiongroup -ResultSize Unlimited
$Export = @()
Foreach ($dl in $ALLDLs) {
    get-DistributionGroupMember -Identity $dl.name | foreach-object {
        $export +=  new-object PSObject -property @{
            groupname = $DL.name
            groupemail = $DL.primarysmtpaddress
            membername = $_.name
            memberemail = $_.primarysmtpaddress
        }
    } 
}


$Export | Export-Csv -Path $path -NoTypeInformation
