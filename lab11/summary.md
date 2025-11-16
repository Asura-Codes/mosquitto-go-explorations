# Lab 11: MQTT in the browser

A Go program publishes over TCP. A web page receives the same messages over WebSockets.

## Key points

- Browsers cannot open plain TCP connections, so the broker needs a WebSocket listener (port 9001).
- The page uses MQTT.js. Topics and messages are the same for both kinds of clients.
- The page shows payloads as text. With `innerHTML`, a message could run a script in the browser.

## Output

```text
[<time>] lab11/data: Sensor update #2 - Temperature: 20.20
[<time>] lab11/data: Sensor update #1 - Temperature: 20.10
```

## Notes

`run.ps1` shows the address of `index.html`. Open the file in a browser; the publisher starts as soon as the page is
connected. New messages appear at the top.

The page loads MQTT.js from unpkg.com, so it needs an internet connection. `integrity` makes the browser refuse a changed
file.
