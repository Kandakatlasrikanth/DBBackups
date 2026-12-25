param(
    [ValidateSet("FULL", "DIFF", "LOG")]
    [string]$BackupType 
)

$ServerInstances = '192.168.1.2', '192.168.1.3'
foreach ( $ServerInstance in $ServerInstances){
invoke-command -ComputerName $ServerInstance -ScriptBlock {
$BackupDirectory = "C:\SQLBackups"
$LogFile = "C:\SQLBackups\BackupLog.txt"
$query = @"
EXEC master.dbo.DatabaseBackup
    @Databases = 'USER_DATABASES',
    @Directory = '$BackupDirectory',
    @BackupType = '$BackupType',
    @Verify = 'Y',
    @CleanupTime = 168,
    @CheckSum = 'Y',
    @LogToTable = 'Y';
"@

$Result =Invoke-Sqlcmd `
    -ServerInstance $ServerInstance `
    -Database master `
    -Query $query `
    -Verbose  4>&1

$Result |out-string|out-file $LogFile -Append
}
}
