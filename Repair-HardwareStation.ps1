$backupdir = "C:\GGIT\Software\pps\lshardware_config_backup"
$targetdir = "C:\ProgramData\LS Retail\LS Hardware Station\devices"
$service = "LS Hardware Station"
$logfile = "log.txt"

function main() {
    Remove-Item "$targetdir\*" -Force -ErrorAction SilentlyContinue
    
    if (Test-Path $backupdir) {
        Copy-Item "$backupdir\*" $targetdir 
    } else {
        Write-Output "Unable to find $backupdir"
    }
}

Start-Transcript -Path $logfile
Stop-Service $service
main
Start-Service $service
Stop-Transcript -Path $logfile
