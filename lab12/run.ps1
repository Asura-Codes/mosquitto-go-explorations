#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 12: Collect data from two sites" {
    Build-Programs
    Start-Servers
    Wait-Server mosquitto-hub "edge1-to-hub"
    Wait-Server mosquitto-hub "edge2-to-hub"

    $workers = "A", "B"
    foreach ($worker in $workers) {
        $env:WORKER_ID = $worker
        Start-Program subscriber_hub -log "worker-$worker"
        Wait-Log "worker-$worker" "Subscribed"
    }
    $env:WORKER_ID = $null

    Title "Publishing at site 1"
    Invoke-Program publisher_edge "-broker=localhost:1884" "-prefix=edge1" "-id=pub-edge1"
    Title "Publishing at site 2"
    Invoke-Program publisher_edge "-broker=localhost:1885" "-prefix=edge2" "-id=pub-edge2"
    Start-Sleep 1

    $total = 0
    foreach ($worker in $workers) {
        Show-Log "worker-$worker"
        $total += Get-Count "worker-$worker" "Processing"
    }
    Check ($total -eq 10) "the workers processed the ten messages of both sites."
}
