$backupdir = "C:\GGIT\Software\pps\lshardware_config_backup"
$sourcedir = "C:\ProgramData\LS Retail\LS Hardware Station\devices"
$logfile = "log.txt"

function main() {
    New-Item $backupdir -ItemType directory -ErrorAction SilentlyContinue
    
    if (Test-Path $backupdir) {
        Copy-Item "$sourcedir/*" $backupdir 
    } else {
        Write-Output "Unable to backup LS Hardware Station Config Files"
    }
}

Start-Transcript -Path $logfile
main
Start-Transcript
