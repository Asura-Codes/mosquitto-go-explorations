# Lab 4: Messages for an offline subscriber

The subscriber connects, disconnects, and comes back after five messages were published. It still receives all of them.

## Key points

- With `CleanSession=false` the broker remembers the subscriptions of a client.
- The client must return with the same client ID.
- The broker queues only QoS 1 and QoS 2 messages. `max_queued_messages 100` limits the queue.

## Output

```text
Connecting as ClientID: lab4-persistent-subscriber (CleanSession: false)...
--> RECEIVED: Alert #1 | Topic: lab4/alerts | QoS: 1
--> RECEIVED: Alert #2 | Topic: lab4/alerts | QoS: 1
...
Subscribed to lab4/alerts. Waiting for messages...
```

## Notes

The alerts arrive before the line "Subscribed": the broker sends the queue as soon as the client is connected.
