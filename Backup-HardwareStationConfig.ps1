$backupdir = "C:\GGIT\Software\pps\lshardware_config_backup"
$sourcedir = "C:\ProgramData\LS Retail\LS Hardware Station\devices"

function main() {
    New-Item $backupdir -ItemType directory -ErrorAction SilentlyContinue
    
    if (Test-Path $backupdir) {
        Copy-Item "$sourcedir/*" $backupdir 
    } else {
        LogError -Log "Unable to backup LS Hardware Station Config Files"
    }
}

function LogError() {
    param (
        [string] $log
    )

    Set-Content "log.txt" $log
}

main
