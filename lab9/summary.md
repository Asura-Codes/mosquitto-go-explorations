# Lab 9: Connect two brokers with a bridge

A sensor publishes to a local broker (leaf). The leaf forwards the message to a central broker (hub) under another topic.

## Key points

- `connection` and `address` in the configuration of the leaf open the bridge. The hub needs no change.
- `topic # out 1 leaf_sensor/ hub_sensor/` sends messages from leaf to hub with QoS 1 and replaces the prefix.
- The publisher knows only the local broker.

## Output

```text
Publishing to leaf_sensor/temperature: 25.5
[Hub Recv] Topic: hub_sensor/temperature | Payload: 25.5
```
