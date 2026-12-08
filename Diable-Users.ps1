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

