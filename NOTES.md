# Notes

## Why Debian instead of Ubuntu?

Ubuntu 24.04's `chromium-browser` package is a Snap wrapper — Snap doesn't work inside Docker containers. Debian Bookworm ships a proper `chromium` deb package, so that's the base image used here.

## Harmless dbus errors

When Chromium starts you'll see errors like:

```
Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket
```

These are safe to ignore. Docker containers don't run a system dbus by default. Chromium logs the failure but continues working normally.

## docker group / permission issue

If you get `permission denied while trying to connect to the Docker daemon`, your shell session was started before your user was added to the `docker` group. Fix it by opening a new terminal or running:

```bash
newgrp docker
```

The `run-chromium.sh` script handles this automatically using `sg docker` as a fallback.

## X11 security

The script runs `xhost +local:docker` before launch to let the container reach your X server, then immediately revokes it with `xhost -local:docker` when Chromium closes. This keeps the access window as narrow as possible.

## Chromium flags used

| Flag | Reason |
|------|--------|
| `--no-sandbox` | Required — Linux user namespaces are restricted inside Docker |
| `--disable-dev-shm-usage` | Docker's `/dev/shm` defaults to 64 MB; without this flag Chromium crashes on heavy pages |
| `--disable-gpu` | No GPU passthrough in this setup; avoids GPU-related startup errors |
