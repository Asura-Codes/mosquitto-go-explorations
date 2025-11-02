#Requires -Version 7
# Functions that all labs use. Each run.ps1 loads this file.
$ErrorActionPreference = "Stop"
$PSNativeCommandUseErrorActionPreference = $false
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$script:Programs = @{}

function Title([string]$text) { Write-Host "`n--- $text" }

# Runs docker compose, hides its progress messages and stops the lab if the command fails.
function Compose {
    $out = docker compose --progress quiet @args 2>&1
    if ($LASTEXITCODE -ne 0) { throw "docker compose $args failed: $out" }
}

# Waits until the condition is true and stops the lab if this takes too long.
function Wait-Until([string]$what, [scriptblock]$condition, [int]$seconds = 60) {
    $end = (Get-Date).AddSeconds($seconds)
    while (-not (& $condition)) {
        if ((Get-Date) -gt $end) { throw "Waited $seconds seconds for: $what" }
        Start-Sleep -Milliseconds 200
    }
}

function Test-PortInUse([int]$port) {
    $listeners = [Net.NetworkInformation.IPGlobalProperties]::GetIPGlobalProperties().GetActiveTcpListeners()
    return $listeners.Port -contains $port
}

function Assert-Docker {
    docker info --format "{{.ID}}" 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "Docker does not answer. Start Docker Desktop and try again." }
}

# Runs a command in a new container that sees the folder of the lab as /work.
function Invoke-Container {
    Assert-Docker
    $out = docker run --rm -v "${PWD}:/work" -w /work @args 2>&1
    if ($LASTEXITCODE -ne 0) { throw "docker run $args failed: $out" }
}

# Starts the brokers from docker-compose.yml and waits until each of them is ready.
function Start-Servers {
    Assert-Docker
    Compose down -v --remove-orphans --timeout 5

    $services = @((docker compose config --format json | ConvertFrom-Json).services.PSObject.Properties)
    foreach ($port in $services.Value.ports.published) {
        # A port of the last lab can need a moment until it is free.
        for ($i = 0; $i -lt 15 -and (Test-PortInUse $port); $i++) { Start-Sleep -Milliseconds 200 }
        if (Test-PortInUse $port) {
            throw "Port $port is in use. Stop the other program or lab and try again. 'docker ps' lists running containers."
        }
    }

    Write-Host "Starting the servers. The first start downloads the images."
    Compose up -d --build
    foreach ($service in $services) {
        if ($service.Value.image -like "*mosquitto*") { Wait-Server $service.Name " running" }
    }
}

# Waits until the log of a server contains a text.
function Wait-Server([string]$service, [string]$text) {
    Wait-Until "'$text' in the log of $service" { (docker compose logs $service 2>&1 | Out-String).Contains($text) }
}

# Builds the program in every folder that has a main.go. Programs with a Dockerfile are built by Docker.
function Build-Programs {
    Write-Host "Building the programs. The first build downloads the Go modules."
    foreach ($folder in Get-ChildItem -Directory) {
        if (-not (Test-Path "$folder/main.go") -or (Test-Path "$folder/Dockerfile")) { continue }
        go build -C "$folder" -o "../$($folder.Name).exe" .
        if ($LASTEXITCODE -ne 0) { throw "The program $($folder.Name) could not be built." }
    }
}

# Runs a program and stops the lab if the program fails.
function Invoke-Program([string]$program) {
    & "./$program.exe" @args
    if ($LASTEXITCODE -ne 0) { throw "$program ended with exit code $LASTEXITCODE." }
}

# Starts a program in the background. Its output goes to out/<log>.log.
function Start-Program([string]$program, [string[]]$arguments = @(), [string]$log = $program, [string]$inputFile = "") {
    $options = @{
        FilePath               = "./$program.exe"
        PassThru               = $true
        NoNewWindow            = $true
        RedirectStandardOutput = "out/$log.log"
        RedirectStandardError  = "out/$log.err"
    }
    if ($arguments) { $options.ArgumentList = $arguments }
    if ($inputFile) { $options.RedirectStandardInput = $inputFile }
    $script:Programs[$log] = Start-Process @options
}

# Ends a background program at once, like a crash.
function Stop-Program([string]$log) {
    $process = $script:Programs[$log]
    if (-not $process.HasExited) {
        Stop-Process -Id $process.Id -Force
        $process.WaitForExit()
    }
}

# Returns the output of a background program: first the normal output, then the messages of the Go package log.
function Read-Log([string]$log) {
    foreach ($file in "out/$log.log", "out/$log.err") {
        if (Test-Path $file) { Get-Content $file -Encoding utf8 }
    }
}

function Get-Count([string]$log, [string]$text) {
    return @(Read-Log $log | Select-String $text -SimpleMatch).Count
}

# Waits until a text was printed <count> times. If it does not come, the lab goes on, so that you can see the output.
function Wait-Log([string]$log, [string]$text, [int]$count = 1, [int]$seconds = 20) {
    $end = (Get-Date).AddSeconds($seconds)
    while ((Get-Count $log $text) -lt $count) {
        if ((Get-Date) -gt $end) {
            Write-Host "Waited $seconds seconds for '$text' ($count times) in the output of $log." -ForegroundColor Yellow
            return
        }
        Start-Sleep -Milliseconds 200
    }
}

# Finds the broker that a client is connected to, from the logs of the brokers.
function Find-Broker([string]$client, [string[]]$brokers) {
    $broker = $brokers | Where-Object { (docker compose logs $_ 2>&1 | Out-String).Contains(" as $client ") } | Select-Object -Last 1
    Write-Host "$client is connected to $broker"
    return $broker
}

function Show-Log([string]$log) {
    Title "Output of $log"
    Read-Log $log | ForEach-Object { Write-Host $_ }
}

# Stops the lab if a result is not as expected.
function Check([bool]$ok, [string]$text) {
    if (-not $ok) { throw "Not as expected: $text" }
    Write-Host "`nOK: $text" -ForegroundColor Green
}

# Runs a lab. Programs and servers are stopped at the end, also after an error or Ctrl+C.
function Invoke-Lab([string]$title, [scriptblock]$steps) {
    $failed = $false
    Push-Location $MyInvocation.PSScriptRoot
    try {
        Write-Host "=== $title"
        if (Test-Path out) { Remove-Item out -Recurse -Force }
        New-Item out -ItemType Directory | Out-Null
        & $steps
    }
    catch {
        $failed = $true
        Write-Host "`nThe lab stopped: $($_.Exception.Message)" -ForegroundColor Red
    }
    finally {
        foreach ($log in @($script:Programs.Keys)) { Stop-Program $log }
        if (Test-Path docker-compose.yml) { docker compose --progress quiet down -v --timeout 5 2>&1 | Out-Null }
        Pop-Location
    }
    if ($failed) { exit 1 }
}
