# $action=New-ScheduledTaskAction -Execute 'Powershell.exe' -Argument 'E:\PS1_VSCode\review2.ps1'
# $trigger=New-ScheduledTaskTrigger -Daily -At 2:00pm

# 
# Register-ScheduledTask -Action $action -Trigger $trigger -TaskName "Security log daily" -Description "To avoid issues, check this log daily"
# Define the number of Entries
$numberOfEntries=50

# Get the most recent security log entries
$securityLogEntries=Get-WinEvent -LogName security -MaxEvents $numberOfEntries | Select-Object TimeCreated,Id,LevelDisplayName,Message

# Define the path for the csv file
$csvPath="C:\scripts\secLog.csv"

# Export the security log entries to a CSV file
$securityLogEntries | Export-Csv 'C:\scripts\secLog.csv' -NoTypeInformation

# Output the message confirmation
Write-Host "The last $numberOfEntries" security event log entries have been exported to $csvPath




$action=New-ScheduledTaskAction -Execute 'Powershell.exe' -Argument "C:\scripts\review_Scps.ps1"

$trigger=New-ScheduledTaskTrigger -Daily -At 2:35PM

Register-ScheduledTask -Action $action -Trigger $trigger -TaskName "security log dayly"