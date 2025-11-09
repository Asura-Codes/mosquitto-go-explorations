# Lab 5: Last will and request-reply

One client ends without saying goodbye, and the broker reports it. Then a requester asks a responder over MQTT and waits
for the answer.

## Key points

- A client gives its last will to the broker when it connects. The broker publishes it if the connection ends without a
  `DISCONNECT` packet.
- MQTT 3.1.1 has no request-reply. The two clients agree on topics: `lab5/request/<id>` and `lab5/response/<id>`.
- The requester subscribes to the answer before it sends the question. Otherwise the answer could be lost.

## Output

```text
[MONITOR] Topic: lab5/status/lwt-client | Payload: ONLINE
[MONITOR] Topic: lab5/status/lwt-client | Payload: OFFLINE (Crashed/Unexpected)
[MONITOR] Topic: lab5/request/req-123 | Payload: Hello Responder!
[MONITOR] Topic: lab5/response/req-123 | Payload: ACK: Hello Responder!
```

## Notes

Here the operating system closes the socket, so the broker notices at once. If a network cable is pulled, it waits for
1.5 times the keep-alive interval.
