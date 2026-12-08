Disable all users in Tenant

#install module 
connect-MgGraph "User .ReadWrite .All" , "Directory.Read.All"

$ExcludedAdmins = @(
    "enter admin email", "enter admin email",
)

$Users = Get-MgUser -All -Filter "accountEnabled eq true" 

ForEach-Object {
    Update-MgUser -USerId
}

#missing the conditional staement to check if the item is an excluded admin
#change admin accounts to ours. We need to be excluded 