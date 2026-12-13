$backupdir = "C:\GGIT\Software\pps\backup"
$sourcedir = "C:\ProgramData\LS Retail\LS Hardware Station\devices"

function main() {
    New-Item $backupdir -ItemType directory -ErrorAction SilentlyContinue
    
    if (Test-Path $backupdir) {
        Write-Output "hello"
        Copy-Item "$sourcedir/*" $backupdir 
    }
}

main
