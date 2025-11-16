#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 9: Connect two brokers with a bridge" {
    Build-Programs
    Start-Servers
    Wait-Server mosquitto-hub "edge-to-cloud"

    Start-Program subscriber_hub
    Wait-Log subscriber_hub "Subscribing"
    Start-Sleep 1

    Title "Publishing to the leaf"
    Invoke-Program publisher_leaf
    Wait-Log subscriber_hub "Hub Recv" 1 5

    Show-Log subscriber_hub
    Check ((Get-Count subscriber_hub "hub_sensor/temperature") -eq 1) "the hub received the message under its new topic."
}
