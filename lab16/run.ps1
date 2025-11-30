#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 16: Copy messages between brokers" {
    Build-Programs
    Start-Servers
    Wait-Server haproxy "Loading success"
    Wait-Until "two bridges to the central broker" { (docker compose logs mosquitto1 2>&1 | Select-String "bridge-to-hub").Count -ge 2 }

    Start-Program subscriber
    Wait-Log subscriber "Subscribed"
    Start-Sleep 1
    Start-Program publisher
    Wait-Log publisher "Published" 5
    Wait-Log subscriber "Received" 5 5

    Show-Log publisher
    Show-Log subscriber
    Title "Connections"
    $first = Find-Broker go_subscriber mosquitto1, mosquitto2, mosquitto3
    $second = Find-Broker go_publisher mosquitto1, mosquitto2, mosquitto3
    Check ((Get-Count subscriber "Received") -ge 5) "the subscriber gets the messages."
    Check ($first -ne $second) "the two programs use different brokers."
}
