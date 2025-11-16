#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 11: MQTT in the browser" {
    Build-Programs
    Start-Servers

    Title "Open this file in a browser. The publisher starts when the page is connected"
    Write-Host "$PWD\index.html"
    Wait-Until "a browser that opens index.html" { (docker compose logs mosquitto 2>&1 | Out-String).Contains(" as mqttjs_") } 600

    Title "Publishing for 20 seconds. Watch the page"
    Invoke-Program publisher
}
