$ppsdir = "C:\GGIT\Software\pps"
New-Item $ppsdir -ItemType directory -ErrorAction SilentlyContinue


function main() {
    Set-Location "C:/GGITTEMP"
    Invoke-WebRequest https://github.com/Kai-Drysdale/pps/archive/refs/heads/main.zip -Outfile pps.zip
    Expand-Archive "pps.zip"
    Copy-Item "pps\pps-main\*" $ppsdir -Recurse -Force


    Remove-Item "pps.zip"
    Remove-Item -Recurse "pps"
}

main
