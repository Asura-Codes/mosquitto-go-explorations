#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 8: Broker statistics" {
    Build-Programs
    Start-Servers
    Start-Program monitor
    Wait-Log monitor "`$SYS/broker/version" 1 5

    Title "Publishing one message"
    docker compose exec -T mosquitto mosquitto_pub -t test/activity -m hello
    Start-Sleep 3

    Title "Output of monitor, without the lines about load"
    Read-Log monitor | Where-Object { $_ -notmatch "/load/" } | ForEach-Object { Write-Host $_ }
    Check ((Get-Count monitor "`$SYS/broker/version") -gt 0) "the broker publishes its own numbers."
}
