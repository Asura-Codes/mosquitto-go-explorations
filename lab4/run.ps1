#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 4: Messages for an offline subscriber" {
    Build-Programs
    Start-Servers

    Title "The subscriber connects once and goes offline"
    Start-Program subscriber "-clean=false" first
    Wait-Log first "Subscribed"
    Stop-Program first
    Show-Log first

    Title "Publishing while the subscriber is offline"
    Invoke-Program publisher

    Title "The subscriber comes back"
    Start-Program subscriber "-clean=false" second
    Wait-Log second "RECEIVED" 5 5
    Show-Log second
    Check ((Get-Count second "RECEIVED") -eq 5) "all five messages waited for the subscriber."
}
