#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

run_chromium() {
    # Build the image on first run if it doesn't exist
    if ! docker image inspect chromium-docker >/dev/null 2>&1; then
        docker build -t chromium-docker "$SCRIPT_DIR"
    fi

    xhost +local:docker >/dev/null 2>&1

    docker run --rm \
        -e DISPLAY="$DISPLAY" \
        -v /tmp/.X11-unix:/tmp/.X11-unix \
        --name chromium-docker \
        chromium-docker

    xhost -local:docker >/dev/null 2>&1
}

# Use sg to ensure docker group is active (handles sessions started before group was assigned)
if id -nG | grep -qw docker; then
    run_chromium
else
    sg docker -c "$(declare -f run_chromium); run_chromium"
fi
