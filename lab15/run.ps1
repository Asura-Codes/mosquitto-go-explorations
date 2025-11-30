#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 15: Load balancing and its limit" {
    Build-Programs
    Start-Servers
    Wait-Server haproxy "Loading success"

    Start-Program subscriber
    Wait-Log subscriber "Subscribed"
    Start-Program publisher
    Wait-Log publisher "Published" 5
    Start-Sleep 1

    Show-Log subscriber
    Show-Log publisher
    Title "Connections"
    $first = Find-Broker go_subscriber mosquitto1, mosquitto2, mosquitto3
    $second = Find-Broker go_publisher mosquitto1, mosquitto2, mosquitto3
    Check ((Get-Count subscriber "Received") -eq 0) "the subscriber gets nothing."
    Check ($first -ne $second) "the two programs use different brokers."
}
