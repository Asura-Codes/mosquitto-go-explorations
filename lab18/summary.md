# Lab 18: Ask an external service for access

The broker sends every login and access check to a small HTTP service written in Go.

## Key points

- The plugin `mosquitto-go-auth` calls `/user` for a login and `/acl` for a topic.
- HTTP status 200 allows the request, any other status denies it.
- The plugin caches the answers, so not every message causes a request.

## Output

```text
[mallory] Failed to connect: not Authorized

[alice] Published to sensors/bob: Hello from alice at <time>

[bob] Subscribed to sensors/bob
[bob] Received on sensors/bob: Hello from bob at <time>

[ACL] Access check for user: bob, topic: sensors/bob, access: 2
[ACL] Access check for user: alice, topic: sensors/bob, access: 2
```

## Notes

Access 1 means read, 2 write and 4 subscribe. Alice may read `sensors/#`, but write only to `sensors/alice`. Her client
prints "Published", because MQTT 3.1.1 does not report the refusal. Bob receives only his own messages.

The passwords are in the source code to keep the lab short. Do not do this in a real system.

The original plugin is archived. The lab uses the image of a
[maintained copy](https://github.com/lhns/mosquitto-go-auth).
