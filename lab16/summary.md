# Lab 16: Copy messages between brokers

The programs are those of lab 15, again on two different brokers. This time the brokers are connected with bridges, and the
subscriber receives every message.

## Key points

- `mosquitto2` and `mosquitto3` open a bridge to `mosquitto1`. A message from one of them reaches the other one through the
  central broker.
- The star shape avoids loops: the central broker opens no bridge itself.
- `topic # both 1` copies all topics in both directions with QoS 1.
- HAProxy waits until the brokers answer (`healthcheck` in `docker-compose.yml`). Otherwise it can take one of them for
  broken and send both programs to the same broker.

## Output

```text
Received: Message 0 from Publisher from topic: test/topic
Received: Message 1 from Publisher from topic: test/topic
Received: Message 2 from Publisher from topic: test/topic

go_subscriber is connected to mosquitto2
go_publisher is connected to mosquitto3
```

## Notes

The central broker is a single point of failure: without it, the two others cannot exchange messages.

Bridges copy messages, not sessions. A client with a persistent session must return to the same broker; `stick on src` in
`haproxy.cfg` does this for clients with different addresses.
