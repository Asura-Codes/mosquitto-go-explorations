#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 2: Publish and subscribe" {
    Build-Programs
    Start-Servers

    Start-Program subscriber
    Wait-Log subscriber "Subscribed"

    Title "Publishing"
    Invoke-Program publisher
    Wait-Log subscriber "sensor/humidity/livingroom" 1 5

    Show-Log subscriber
    Check ((Get-Count subscriber "RECEIVED") -eq 3) "three of the four messages arrived."
}
