# Release notes

This file summarizes selected gateway milestones. See the [official downloads page](https://modrealtime.ai/downloads) for available package builds and [documentation](https://modrealtime.ai/docs/sip-realtime-ai) for current configuration and API details.

## v1.6.0

- Bidirectional RFC 4733 DTMF for negotiated SIP RTP/SRTP calls, exposed via Lua and the administrative EventBus.
- Real-time per-call statistics across SIP, WebRTC and native WebSocket media sessions.
- Selected standard Lua library functionality in the restricted execution environment.

## v1.5.0 series

- Codec-independent PCM16 audio pipeline and native Opus support.
- Native audio-only WebRTC with ICE, DTLS-SRTP and authenticated signaling.
- Native incoming WebSocket media sessions (introduced in Debian package 1.5.0-2), including the FreeSWITCH connector.
- Three independent media transports using the shared AI and audio pipeline.

## v1.4.1

- Generic bidirectional WebSocket provider for custom AI/audio backends.

## v1.3.0

- Embedded Lua 5.4 call routing and session control.

For release availability, evaluation and support, visit [modrealtime.ai](https://modrealtime.ai).
