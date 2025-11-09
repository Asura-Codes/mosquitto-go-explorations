# Lab 6: Users and access rights

Two users log in with a password. `admin` may use all topics, `sensor` may only write to `sensors/temp` and read
`commands/sensor`.

## Key points

- `allow_anonymous false` and `password_file` require a login. The file contains hashes, not passwords.
- `acl_file` lists the topics each user may read or write.
- The broker runs as the user `mosquitto`, so `init_auth.sh` gives it the password file.

## Output

```text
[SENSOR] Publishing to Allowed Topic: sensors/temp
SUCCESS: Message sent.
[SENSOR] Publishing to Denied Topic: admin/secret
INFO: Message sent (Broker may silently drop it due to ACL).

[ADMIN] RECEIVED: sensors/temp | Payload: 25.5C
```

## Notes

The admin never sees `admin/secret`. With MQTT 3.1.1 the broker drops the message without telling the sensor.

The passwords are in the source code to keep the lab short. Do not do this in a real system.
