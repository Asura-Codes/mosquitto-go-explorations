# Lab 8: Broker statistics

A monitor subscribes to `$SYS/#`, where Mosquitto publishes its own numbers: clients, messages, bytes and load.

## Key points

- `sys_interval 1` updates the topics every second.
- `#` alone does not include topics that start with `$`. You have to subscribe to `$SYS/#`.
- `log_type` selects what the broker writes to its log.

## Output

```text
[SYS] $SYS/broker/version                      | mosquitto version 2.0.22
[SYS] $SYS/broker/clients/connected            | 1
[SYS] $SYS/broker/publish/messages/received    | 1
```

## Notes

The script leaves out the lines about load. The complete output is in `out/monitor.log`.

Other brokers use other `$SYS` topics. Protect them in a real system, because they show how it is used.
