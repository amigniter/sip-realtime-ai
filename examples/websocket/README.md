# Native inbound WebSocket audio

A trusted server-side client can connect directly to `wss://gateway.example.com:8081/endpoint/sales` with an administrative Bearer token in the HTTP Authorization header. Enable the listener, configure TLS and the administrative token hash, and create the named AI profile first.

| Property | Value |
|---|---|
| Message type | Binary |
| Format | Signed little-endian PCM16 |
| Sample rate | 8000 Hz |
| Channels | Mono |
| Frame duration | 20 ms |
| Frame size | 320 bytes (160 samples) |

Send and receive raw audio frames paced in real time. Do not add RTP, WAV, JSON or Base64 headers. Keep the connection open during the call; closing it terminates the associated call.

This endpoint is distinct from administrative EventBus, browser signaling and the outbound generic WebSocket AI provider. Do not expose the administrative token to untrusted browser clients.

[WebSocket endpoint documentation](https://modrealtime.ai/docs/sip-realtime-ai#websocket-endpoint)
