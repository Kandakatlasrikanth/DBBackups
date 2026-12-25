param(
    [ValidateSet("FULL","DIFF","LOG")]
    [string]$BackupType 
)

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
    -ServerInstance "localhost" `
    -Database master `
    -Query $query `
    -Verbose  4>&1

$Result |out-string|out-file $LogFile -Append

