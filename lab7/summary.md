# Lab 7: MQTT 5: shared subscriptions and properties

Ten messages are divided between two workers. Each message carries two user properties and expires after 60 seconds.

## Key points

- Subscribers of `$share/processing-group/v5/demo` form a group. Each message goes to one member.
- User properties are key-value pairs next to the payload, similar to HTTP headers.
- The broker deletes a waiting message when its expiry time is over.
- MQTT 5 needs another Go library: `paho.golang` instead of `paho.mqtt.golang`.

## Output

```text
[WORKER A] Received: Message #1
           Properties: [{app-version 1.0.0} {sequence 1}]
[WORKER A] Received: Message #3
           Properties: [{app-version 1.0.0} {sequence 3}]

[WORKER B] Received: Message #2
           Properties: [{app-version 1.0.0} {sequence 2}]
```

## Notes

Mosquitto takes turns between the workers. The MQTT standard leaves the choice to the broker, so do not rely on this
order.
