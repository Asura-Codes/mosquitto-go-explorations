#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 14: High availability with three independent brokers" {
    Build-Programs
    Start-Servers

    Start-Program subscriber
    Wait-Log subscriber "Subscribed"
    Start-Program publisher
    Wait-Log subscriber "RECEIVED" 3

    Title "Stopping the first broker"
    $before = Get-Count subscriber "RECEIVED"
    Compose stop --timeout 5 mosquitto-primary
    Wait-Log subscriber "Subscribed" 2 60
    Wait-Log subscriber "RECEIVED" ($before + 3) 30

    Show-Log publisher
    Show-Log subscriber
    Check ((Get-Count subscriber "RECEIVED") -ge ($before + 3)) "the subscriber continues with another broker."
}
