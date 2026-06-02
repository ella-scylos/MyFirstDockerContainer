# MyFirstDockerContainer — Chromium in Docker

Runs Chromium inside a Docker container with X11 forwarding so it displays on your host desktop. A `.desktop` launcher on your desktop starts the container on demand — nothing runs until you click the icon.

## Requirements

- Docker
- Linux with an X11 display server
- User must be in the `docker` group

## Files

| File | Purpose |
|------|---------|
| `Dockerfile` | Builds the Chromium image on Debian Bookworm |
| `run-chromium.sh` | Launches the container with X11 forwarding |
| `chromium.png` | Desktop launcher icon (128×128) |

## Setup

**1. Build the image** (one-time):
```bash
docker build -t chromium-docker .
```

**2. Create the desktop launcher:**
```ini
[Desktop Entry]
Version=1.0
Type=Application
Name=Chromium (Docker)
Exec=/path/to/run-chromium.sh
Icon=/path/to/chromium.png
Terminal=false
Categories=Network;WebBrowser;
```

Save as `~/.local/share/applications/chromium-docker.desktop` or drop it on your desktop, then mark it executable:
```bash
chmod +x chromium-docker.desktop
```

**3. Click the icon** — Chromium opens. When you close it, the container stops and removes itself automatically.

## How it works

`run-chromium.sh` runs:
```bash
docker run --rm \
    -e DISPLAY=$DISPLAY \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    chromium-docker
```

- `--rm` — container is deleted when Chromium exits
- `-e DISPLAY` / `-v /tmp/.X11-unix` — X11 socket forwarded from host to container
- `xhost +local:docker` grants access before launch and is revoked immediately after
