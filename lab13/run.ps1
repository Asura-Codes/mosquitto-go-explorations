#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 13: Encryption with mutual TLS" {
    Build-Programs
    Write-Host "Creating the certificates."
    Invoke-Container --entrypoint sh alpine/openssl:3.5.3 gen_certs.sh
    Start-Servers

    Start-Program secure_sub
    Wait-Log secure_sub "Subscribed"

    Title "Publishing over TLS"
    Invoke-Program secure_pub
    Wait-Log secure_sub "Received" 5 5

    Show-Log secure_sub
    Check ((Get-Count secure_sub "Received") -eq 5) "five messages arrived over encrypted connections."
}
