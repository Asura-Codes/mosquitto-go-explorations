#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 10: Keep state in retained messages" {
    Build-Programs
    Start-Servers

    Title "Storing three values"
    Invoke-Program publisher

    Title "Starting the monitor. It reads the stored values"
    Start-Program monitor
    Wait-Log monitor "[RETAINED]" 3 5

    Title "Storing the values again. The monitor sees live updates"
    Invoke-Program publisher
    Start-Sleep 1

    Title "Deleting one value"
    Invoke-Program deleter settings/mode
    Start-Sleep 1

    Show-Log monitor
    Check ((Get-Count monitor "[RETAINED]") -eq 3) "the monitor read three stored values."
    Check ("$(Read-Log monitor | Select-Object -Last 1)".Trim() -eq "Recv: settings/mode =") "the last message was the deletion."
}
