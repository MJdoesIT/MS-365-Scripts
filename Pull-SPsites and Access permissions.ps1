Pull list of all sharepoint sites and access permissions

#Connect to SharePoint Admin
#Get all sites 
#Loop sites
#Pull SP groups and members 
exxport 








Connect-SPOService -URL https://
$Path= "C:\temp\All SP sites and permissions.csv"
$SPOSites = Get-SPOSite 
$Export = @()
ForEach ($Site in $SPOSites) {
  



    
}
}
