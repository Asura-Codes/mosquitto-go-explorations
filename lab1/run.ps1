#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 1: Start a broker" {
    Start-Servers

    Title "Log of the broker"
    docker compose logs --no-log-prefix mosquitto

    Title "One client waits for a message, another one sends it"
    $out = docker compose exec -T mosquitto sh -c "mosquitto_sub -t lab1/hello -C 1 -W 5 -v & sleep 1; mosquitto_pub -t lab1/hello -m 'Hello MQTT'; wait" 2>&1
    $out | ForEach-Object { Write-Host $_ }
    Check (($out -join " ") -match "lab1/hello Hello MQTT") "the message arrived."
}
