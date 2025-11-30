# Lab 14: High availability with three independent brokers

The publisher sends every message to three brokers. The subscriber uses one of them and moves to another one when it fails.

## Key points

- The brokers do not know each other. The publisher makes the copies.
- The Paho client tries the next address in its list after a lost connection.
- `IsConnected()` is also true while a client reconnects. The publisher uses `IsConnectionOpen()`, so that it does not
  wait for a dead broker.

## Output

```text
<< RECEIVED: Critical Data #2 from critical/metrics
Subscriber Connection LOST: EOF
Subscriber RECONNECTING (Searching for active broker)...
Subscriber CONNECTED.
Subscribed to critical/metrics
<< RECEIVED: Critical Data #3 from critical/metrics
```

## Notes

Messages can be lost while the subscriber changes the broker. They can also arrive twice: a broker keeps messages for a
client with a persistent session and sends them when the client returns. A real program must recognise repeated messages.

The price of this pattern is three times the traffic and more code in the publisher.
