# Learn MQTT with Mosquitto and Go

18 small labs for developers who are new to MQTT. They start with a first message and end with encryption, high
availability and external user management. Each lab shows one idea, runs on your own computer and has a short summary.

Created by Asura Codes with the support of AI tools.

## Labs

| Topic | Lab | What it shows |
|---|---|---|
| Basics | [1](lab1/summary.md) | Start a broker |
|  | [2](lab2/summary.md) | Publish and subscribe |
|  | [3](lab3/summary.md) | Quality of service and retained messages |
|  | [4](lab4/summary.md) | Messages for an offline subscriber |
| Patterns and access | [5](lab5/summary.md) | Last will and request-reply |
|  | [6](lab6/summary.md) | Users and access rights |
| MQTT 5 and monitoring | [7](lab7/summary.md) | MQTT 5: shared subscriptions and properties |
|  | [8](lab8/summary.md) | Broker statistics |
| Several brokers and other clients | [9](lab9/summary.md) | Connect two brokers with a bridge |
|  | [10](lab10/summary.md) | Keep state in retained messages |
|  | [11](lab11/summary.md) | MQTT in the browser |
|  | [12](lab12/summary.md) | Collect data from two sites |
| Encryption | [13](lab13/summary.md) | Encryption with mutual TLS |
| High availability | [14](lab14/summary.md) | High availability with three independent brokers |
|  | [15](lab15/summary.md) | Load balancing and its limit |
|  | [16](lab16/summary.md) | Copy messages between brokers |
| User management | [17](lab17/summary.md) | Manage users at runtime |
|  | [18](lab18/summary.md) | Ask an external service for access |

The labs build on each other up to lab 4. After that you can choose what interests you.

## Requirements

- Windows 10 or 11
- [Go](https://go.dev/dl/) 1.25.2 or later
- [Docker Desktop](https://docs.docker.com/desktop/setup/install/windows-install/). It must be running before you start a lab.
- [PowerShell 7](https://learn.microsoft.com/powershell/scripting/install/install-powershell-on-windows). The command is
  `pwsh`; the older `powershell` does not run the labs.

You should be able to read simple Go code. You do not need to know MQTT.

## Run a lab

```powershell
git clone https://github.com/Asura-Codes/mosquitto-go-explorations.git
cd mosquitto-go-explorations/lab1
./run.ps1
```

The script builds the programs, starts the broker, shows what happens and cleans up, also when you press Ctrl+C. The first
run takes longer, because it downloads the broker and the Go modules. Lab 11 has a web page and waits until you open it.

The labs use Mosquitto 2.0.22 and were tested on Windows 11 with Docker Desktop.

## Use Visual Studio Code

Open the folder of the repository and install the recommended extensions. *Terminal > Run Task* shows one task per lab,
for example `Lab 01: Run`.

To go through a program step by step:

1. Run the lab once. Labs 6, 13 and 17 create their passwords and keys this way.
2. Start the broker: `docker compose up -d` in the folder of the lab.
3. Open the `main.go` of the program and click left of a line number to set a breakpoint.
4. Press F5. If a message says that `dlv` is not available, click *Install*, wait and press F5 again. `dlv` is the debugger
   for Go. The output appears in the *Debug Console*.
5. At the end, run `docker compose down -v`.

## Questions

**Where is the output of the programs that run in the background?** In the folder `out` of the lab, until the next run.

**A lab says "Port 1883 is in use".** Another lab or program uses it, for example a Mosquitto that is installed on your
computer. `docker ps` shows running containers. Go to the folder of the other lab and run `docker compose down -v`.

**PowerShell says that `run.ps1` is not digitally signed.** This happens if you downloaded a ZIP file. Run
`Get-ChildItem -Recurse | Unblock-File` in the folder of the repository, or use `git clone`.

**A lab says "Not as expected".** After you changed the code, this can be the point of the exercise. Without a change, run
the lab again and compare the output with its summary.

**Can I use another version of Mosquitto?** Yes, change `image` in `docker-compose.yml`. The output can differ.

**How do I start my own project?** Copy the folder of the lab that is closest to your idea, together with `lab.ps1` from the
main folder. Change the module name in `go.mod`. For MQTT 5, start with lab 7.

**How do I remove everything?** Delete the folder. `docker image ls` shows the downloaded images, `docker image rm` removes
them.

## Learn with an AI teacher

Open the repository in a coding agent and write "teach me". [AGENTS.md](AGENTS.md) tells the agent to act as a teacher:
it asks what you expect, lets you run the lab, gives you an exercise and helps with hints instead of solutions.

`AGENTS.md` is an open format that many coding agents read. If yours does not, write "read AGENTS.md and teach me". An
agent can make mistakes; the output on your computer is what counts.

The labs work without an agent too.

## Good to know

- Most labs use port 1883. Run one lab at a time.
- The brokers accept connections from your network, many of them without a password. Use the labs only in a network you
  trust.
- User names and passwords in this repository are examples.

## Licence

[MIT](LICENSE)
