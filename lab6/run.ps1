#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 6: Users and access rights" {
    Build-Programs
    Write-Host "Creating the password file."
    Invoke-Container eclipse-mosquitto:2.0.22 sh init_auth.sh
    Start-Servers

    Start-Program admin_client
    Wait-Log admin_client "subscribed"

    Title "The sensor sends to an allowed and to a forbidden topic"
    Invoke-Program sensor_client

    Show-Log admin_client
    Check ((Get-Count admin_client "sensors/temp") -eq 1) "the allowed message arrived."
    Check ((Get-Count admin_client "admin/secret") -eq 0) "the forbidden message did not arrive."
}
