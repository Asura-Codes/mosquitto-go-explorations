# Lab 3: Quality of service and retained messages

The publisher sends a retained message before the subscriber starts, then one message with each quality of service (QoS).

## Key points

- QoS 0 sends once and does not check the result.
- QoS 1 repeats until it is confirmed. The receiver can get a message twice.
- QoS 2 delivers exactly once and needs four packets for it.
- The broker stores the last retained message of a topic and gives it to every new subscriber.

## Output

```text
    Topic:    lab3/config
    Payload:  System Status: ONLINE (Retained)
    QoS:      1
    Retained: true
--------------------------------------------------
    Topic:    lab3/data
    Payload:  Temperature: 20C (QoS 0)
    QoS:      0
    Retained: false
--------------------------------------------------
    Topic:    lab3/data
    Payload:  Temperature: 21C (QoS 1)
    QoS:      1
    Retained: false
--------------------------------------------------
    Topic:    lab3/data
    Payload:  Temperature: 22C (QoS 2)
    QoS:      2
    Retained: false
```

## Notes

QoS applies between a client and the broker. A message sent with QoS 2 arrives with QoS 1 if the subscriber asked for
QoS 1.
