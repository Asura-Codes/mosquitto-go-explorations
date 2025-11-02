# Lab 2: Publish and subscribe

A Go publisher sends four messages. A subscriber listens to `sensor/#` and receives three of them.

## Key points

- `#` matches all levels below `sensor/`. The message on `other/topic` does not match.
- Every client needs its own client ID. The broker disconnects the older of two clients with the same ID.
- `Connect`, `Publish` and `Subscribe` return a token. `token.Wait()` waits for the answer of the broker.

## Output

```text
Subscribed to topic: sensor/#
RECEIVED: Topic: sensor/temp/livingroom, Message: 22.5
RECEIVED: Topic: sensor/temp/kitchen, Message: 25.0
RECEIVED: Topic: sensor/humidity/livingroom, Message: 45.2
```
