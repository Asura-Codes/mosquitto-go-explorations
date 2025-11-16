# Lab 10: Keep state in retained messages

Three settings are stored as retained messages. A monitor that starts later reads the current values at once.

## Key points

- One topic holds one value, like a key-value store.
- A subscriber sees `[RETAINED]` for stored values and no mark for live updates.
- An empty retained message deletes the stored value.

## Output

```text
Recv: [RETAINED] settings/mode = automatic
Recv: [RETAINED] settings/threshold = 25.5
Recv: [RETAINED] status/last_update = <time>
Recv: settings/mode = automatic
Recv: settings/threshold = 25.5
Recv: status/last_update = <time>
Recv: settings/mode =
```

## Notes

The first three lines come from the start of the monitor, the others from later changes. The last line is the deletion of
`settings/mode`. The order of the values can change. The broker stores only the newest value, not the history.
