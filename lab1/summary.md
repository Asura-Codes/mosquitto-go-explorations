# Lab 1: Start a broker

Mosquitto runs in Docker with two listeners: 1883 for MQTT and 9001 for MQTT over WebSockets. One client sends a message to
another one.

## Key points

- `listener` opens a port, `protocol` selects MQTT or WebSockets.
- `allow_anonymous true` lets everybody connect. This is fine for a first test only; lab 6 adds users.
- `persistence true` keeps retained messages and sessions when the broker restarts.

## Output

```text
mosquitto version 2.0.22 starting
Config loaded from /mosquitto/config/mosquitto.conf.
Opening ipv4 listen socket on port 1883.
Opening websockets listen socket on port 9001.
mosquitto version 2.0.22 running

lab1/hello Hello MQTT
```

## Notes

The script uses `mosquitto_sub` and `mosquitto_pub`, two small clients that are part of the container. From lab 2 on, the
clients are Go programs.
