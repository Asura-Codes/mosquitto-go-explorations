#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 5: Last will and request-reply" {
    Build-Programs
    Start-Servers
    Start-Program monitor
    Wait-Log monitor "Monitor active"

    Title "A client crashes"
    & ./lwt_client.exe
    Wait-Log monitor "OFFLINE" 1 5

    Title "A request and its answer"
    Start-Program responder
    Wait-Log responder "Responder active"
    Invoke-Program requester
    Wait-Log monitor "lab5/response" 1 5

    Show-Log monitor
    Check ((Get-Count monitor "OFFLINE") -eq 1) "the broker reported the crash."
    Check ((Get-Count monitor "ACK: Hello Responder!") -eq 1) "the request was answered."
}
