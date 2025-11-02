#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 3: Quality of service and retained messages" {
    Build-Programs
    Start-Servers

    Title "Publishing a retained message. The subscriber does not run yet"
    Invoke-Program publisher -mode retained

    Start-Program subscriber
    Wait-Log subscriber "Retained: true"

    Title "Publishing one message with each QoS"
    Invoke-Program publisher -mode qos
    Wait-Log subscriber "RECEIVED" 4

    Show-Log subscriber
    Check ((Get-Count subscriber "RECEIVED") -eq 4) "the retained message and the three others arrived."
}
