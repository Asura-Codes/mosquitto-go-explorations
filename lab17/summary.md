# Lab 17: Manage users at runtime

The dynamic security plugin stores users and roles. `mosquitto_ctrl` changes them while the broker runs.

## Key points

- A role contains rights, a client is a user with a password, and a client gets one or more roles.
- `sensorRole` may publish and subscribe to `test/topic`. `sensor1` has this role.
- The plugin replaces the password file and access list of lab 6 and needs no restart.

## Output

```text
[sensor1] Connected to ssl://localhost:8883
[sensor1] Subscribed to test/topic
[sensor1] Received: Hello from sensor1 at <time>
```

## Notes

Anybody with the admin password can change all rights. The lab uses `admin` / `secret`; choose a real password outside
the lab.
