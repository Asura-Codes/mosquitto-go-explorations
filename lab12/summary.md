# Lab 12: Collect data from two sites

Two edge brokers forward their data to a hub. Two workers share the load there. This combines labs 7 and 9.

## Key points

- Each edge broker adds its name to the topic: `edge1/data` becomes `aggregated/edge1/data`.
- Without the name, the hub could not tell where a value came from.
- More workers in the group `processors` spread the work without changes to the publishers.

## Output

```text
[Worker A] Processing: aggregated/edge1/data | Payload: Data from pub-edge1: 1
[Worker B] Processing: aggregated/edge1/data | Payload: Data from pub-edge1: 2
[Worker B] Processing: aggregated/edge2/data | Payload: Data from pub-edge2: 1
[Worker A] Processing: aggregated/edge2/data | Payload: Data from pub-edge2: 2
```

## Notes

Which worker gets the first message can change from run to run. With several workers, messages can also be processed in
a different order than they were sent.
