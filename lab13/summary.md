# Lab 13: Encryption with mutual TLS

`gen_certs.sh` creates a certificate authority and certificates for the broker and the client. Both sides check each other.

## Key points

- The client trusts the authority in `ca.crt` and checks the certificate of the broker.
- `require_certificate true` makes the broker refuse clients without a certificate.
- `use_identity_as_username true` takes the user name from the certificate.

## Output

```text
Secure Subscriber Connected!
Subscribed to secure/#
Received: [secure/updates] Secure Message #1
Received: [secure/updates] Secure Message #2
```

## Notes

Port 1883 stays open without encryption, so that you can compare both. Remove this listener in a real system.

`run.ps1` runs `gen_certs.sh` in a container, so you do not need OpenSSL on your computer. The keys stay in `certs/`, which
Git ignores. They are new after each run.
