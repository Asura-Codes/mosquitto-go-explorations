# Lab 15: Load balancing and its limit

HAProxy distributes connections to three brokers. The subscriber receives nothing, and that is the point of this lab.

## Key points

- HAProxy uses round robin: the subscriber lands on one broker, the publisher on the next.
- The brokers share neither messages nor sessions.
- `stick on src` sends all connections from one address to the same broker. This keeps sessions, but does not connect the
  brokers.

## Output

```text
Subscriber Connected to HAProxy (localhost:1883)
Subscribed to 'test/topic'

Publisher Connected to HAProxy (localhost:1883)
Published: Message 0 from Publisher
Published: Message 1 from Publisher

go_subscriber is connected to mosquitto1
go_publisher is connected to mosquitto2
```

## Notes

While the lab runs, <http://localhost:8404/monitor> shows the brokers behind HAProxy. Lab 16 solves the problem with
bridges.
