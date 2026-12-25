#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")"


SIPAI_UID=10001
SIPAI_GID=10001

if [[ $EUID -ne 0 ]]; then
    echo "Please run this script with sudo."
    exit 1
fi

if ! command -v docker >/dev/null 2>&1; then
    echo "Docker is not installed."
    exit 1
fi

if ! docker compose version >/dev/null 2>&1; then
    echo "Docker Compose is not installed."
    exit 1
fi

IMAGE=$(docker compose config --images)

echo "Preparing SIP Realtime AI..."

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
    docker pull "$IMAGE"
fi

mkdir -p config data/playback data/recordings

if [[ ! -f config/sip_realtime_ai.xml ]]; then
    if [[ -n "$(ls -A config)" ]]; then
        echo "Configuration directory is not empty."
        echo "Please check its contents before continuing."
        exit 1
    fi

    echo "Extracting default configuration..."

    CID=$(docker create "$IMAGE")
    trap 'docker rm "$CID" >/dev/null 2>&1 || true' EXIT

    docker cp "$CID:/etc/sip_realtime_ai/." ./config/

    chown -R "${SUDO_UID:-0}:$SIPAI_GID" config
    find config -type d -exec chmod 750 {} +
    find config -type f -exec chmod 640 {} +
else
    echo "Existing configuration preserved."
fi

chown "$SIPAI_UID:$SIPAI_GID" \
    data data/playback data/recordings

chmod 750 data data/playback data/recordings

echo
echo "Setup completed successfully."
echo
echo "Next steps:"
echo "  1. Edit config/sip_realtime_ai.xml"
echo "  2. Configure SIP/RTP addresses and AI provider"
echo "  3. Run: sudo docker compose up -d"
echo
