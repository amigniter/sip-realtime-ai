# SIP Realtime AI — Docker Installation

Deploy SIP Realtime AI using Docker on your own infrastructure.

The official Docker image includes the native gateway and all required
runtime dependencies. No compilation or manual dependency installation
is required.

## Requirements

- Linux host (AMD64 / x86_64)
- Docker Engine
- Docker Compose v2 or newer
- Network access to your AI provider or custom WebSocket backend

## Quick Start

Clone the repository:

```bash
git clone https://github.com/amigniter/sip-realtime-ai.git
cd sip-realtime-ai/docker
```

Prepare the deployment:

```bash
sudo ./setup.sh
```

The setup script automatically:

- Pulls the official Docker image from Docker Hub.
- Extracts the default configuration.
- Creates persistent playback and recording directories.
- Configures filesystem ownership and permissions.
- Preserves existing configuration files.

## Configuration

Edit the main configuration file:

```bash
nano config/sip_realtime_ai.xml
```

Configure the SIP and RTP bind addresses to match your host network.

The default configuration listens on localhost (`127.0.0.1`).

For external SIP endpoints, configure an appropriate host IP address
and allow the required traffic through your firewall.

### Network Ports

| Service | Protocol | Default port |
|---------|----------|--------------|
| SIP | UDP | 5070 |
| RTP | UDP | 10000–19998 |
| WebSocket / WebRTC signaling | TCP | 8081 |

The WebSocket server is disabled by default.

The supplied Compose configuration uses Linux host networking,
allowing direct access to SIP and RTP interfaces without an additional
Docker NAT layer.

### AI Providers

Configure your preferred AI provider and credentials in the
`<profiles>` section of the XML configuration.

Supported integrations include:

- OpenAI Realtime
- Google Gemini Live
- ElevenLabs
- Azure Voice Live
- xAI Grok Voice
- Custom WebSocket backends

Provider-specific JSON configuration files are located in
`config/realtime_ai/`.

### WebSocket and WebRTC

Enable the WebSocket server in the `<websocket>` configuration section
when using EventBus, remote call control, WebRTC signaling or native
WebSocket endpoints.

Generate an administrative authentication token:

```bash
sudo docker compose run --rm --no-deps sip-realtime-ai --generate-token
```

Configure the generated SHA-256 token hash in the XML configuration.

Use TLS (WSS) for production deployments and configure trusted
WebRTC origins when accepting browser connections.

TLS certificate and private key files must be accessible inside
the container and readable by the runtime user.

## Start the Gateway

```bash
sudo docker compose up -d
```

View service status:

```bash
sudo docker compose ps
```

Follow runtime logs:

```bash
sudo docker compose logs -f
```

Stop the gateway:

```bash
sudo docker compose down
```

Restart after configuration changes:

```bash
sudo docker compose restart
```

## Persistent Configuration and Data

The deployment uses the following local directory structure:

```text
docker/
├── compose.yaml
├── setup.sh
├── config/
│   ├── sip_realtime_ai.xml
│   ├── realtime_ai/
│   └── scripts/
└── data/
    ├── playback/
    └── recordings/
```

Configuration is mounted read-only inside the container.

Playback files and call recordings are stored outside the container
and persist across container recreation and image updates.

The gateway runs as a non-root user with UID and GID `10001`.

Keep configuration files and authentication credentials private.

## Updating

Pull the latest image and recreate the container:

```bash
sudo docker compose pull
sudo docker compose up -d
```

Existing configuration and persistent data are preserved.

Back up your configuration and review release notes before updating.

## Version Pinning

By default, the deployment uses:

```text
amigniter/sip-realtime-ai:latest
```

To use a specific release, create a `.env` file:

```bash
echo 'IMAGE=amigniter/sip-realtime-ai:1.7.0-2' > .env
```

Then run:

```bash
sudo docker compose pull
sudo docker compose up -d
```

## Community Edition

The official Docker image runs in Community Edition mode,
supporting up to 10 concurrent calls without license activation.

## Resources

- [Official website](https://modrealtime.ai)
- [Documentation](https://modrealtime.ai)
- [Docker Hub](https://hub.docker.com/r/amigniter/sip-realtime-ai)
- [GitHub repository](https://github.com/amigniter/sip-realtime-ai)

---

**Native media. Realtime intelligence. Your infrastructure.**

Copyright © AMSOFTSWITCH LTD.
