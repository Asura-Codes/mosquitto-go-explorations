#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 7: MQTT 5: shared subscriptions and properties" {
    Build-Programs
    Start-Servers

    $workers = "A", "B"
    foreach ($worker in $workers) {
        $env:WORKER_ID = $worker
        Start-Program subscriber -log "worker-$worker"
        Wait-Log "worker-$worker" "subscribed"
    }
    $env:WORKER_ID = $null

    Title "Publishing ten messages"
    Invoke-Program publisher
    Start-Sleep 1

    $total = 0
    foreach ($worker in $workers) {
        Show-Log "worker-$worker"
        $total += Get-Count "worker-$worker" "Received"
    }
    Check ($total -eq 10) "each of the ten messages went to one worker."
}
