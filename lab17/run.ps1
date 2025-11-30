#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 17: Manage users at runtime" {
    Build-Programs
    Write-Host "Creating the certificates and the first user of the broker."
    Invoke-Container --entrypoint sh alpine/openssl:3.5.3 gen_certs.sh
    if (Test-Path dynamic-security.json) { Remove-Item dynamic-security.json }
    Invoke-Container eclipse-mosquitto:2.0.22 mosquitto_ctrl dynsec init dynamic-security.json admin secret
    Start-Servers

    Title "Creating a role and a user while the broker runs"
    function Invoke-Dynsec {
        Write-Host "dynsec $args"
        docker compose exec -T mosquitto mosquitto_ctrl --cafile /mosquitto/certs/ca.crt -h localhost -p 8883 -u admin -P secret dynsec @args
        if ($LASTEXITCODE -ne 0) { throw "mosquitto_ctrl failed." }
    }
    Invoke-Dynsec createRole sensorRole
    Invoke-Dynsec addRoleACL sensorRole publishClientSend test/topic allow
    Invoke-Dynsec addRoleACL sensorRole subscribeLiteral test/topic allow
    Invoke-Dynsec createClient sensor1 -p password123
    Invoke-Dynsec addClientRole sensor1 sensorRole

    $login = "-user", "sensor1", "-pass", "password123"
    Start-Program client ($login + "-action", "sub") subscriber
    Wait-Log subscriber "Subscribed"
    Start-Program client ($login + "-action", "pub") publisher
    Wait-Log subscriber "Received" 3 10

    Show-Log publisher
    Show-Log subscriber
    Check ((Get-Count subscriber "Received") -ge 3) "the new user may send and receive."
}
