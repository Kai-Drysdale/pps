$backupdir = "C:\GGIT\Software\pps\lshardware_config_backup"
$targetdir = "C:\ProgramData\LS Retail\LS Hardware Station\devices"

function main() {
    Remove-Item "$targetdir\*" -Force -ErrorAction SilentlyContinue
    
    if (Test-Path $backupdir) {
        Copy-Item "$backupdir\*" $targetdir 
    } else {
        LogError -Log "Unable to find $backupdir"
    }
}

function LogError() {
    param (
        [string] $log
    )

    Set-Content "log.txt" $log
}

main
