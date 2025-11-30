#Requires -Version 7
. "$PSScriptRoot/../lab.ps1"

Invoke-Lab "Lab 18: Ask an external service for access" {
    Build-Programs
    Start-Servers

    Start-Program client "-user", "bob", "-pass", "secret456", "-action", "both", "-topic", "sensors/bob" bob
    Wait-Log bob "Subscribed"
    Start-Program client "-user", "alice", "-pass", "password123", "-action", "pub", "-topic", "sensors/bob" alice
    Wait-Log alice "Published" 2
    Wait-Log bob "Received" 3

    Title "Mallory is not a user"
    & ./client.exe -user mallory -pass evil -action sub -topic sensors/mallory
    $refused = $LASTEXITCODE -ne 0

    Show-Log alice
    Show-Log bob
    Title "Log of the service"
    docker compose logs --no-log-prefix auth-service

    Check ((Get-Count bob "Hello from bob") -ge 3) "Bob receives his own messages."
    Check ((Get-Count bob "Hello from alice") -eq 0) "Bob receives nothing from Alice, who may not write to his topic."
    Check $refused "Mallory cannot log in."
}
