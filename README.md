<p align="center">
  <img src="assets/banner.svg" alt="SIP Realtime AI — Three transports. One realtime voice engine. Full control." width="100%">
</p>

<p align="center">
  <a href="https://modrealtime.ai/sip-realtime-ai">Product website</a> ·
  <a href="https://modrealtime.ai/downloads">Download free</a> ·
  <a href="https://hub.docker.com/r/amigniter/sip-realtime-ai">Docker Hub</a> ·
  <a href="https://modrealtime.ai/docs/sip-realtime-ai">Documentation</a> ·
  <a href="https://modrealtime.ai/live-demo">Live demo</a>
</p>

<p align="center">
  <strong>SIP · WebRTC · WS/WSS</strong> &nbsp;|&nbsp; C++17 &nbsp;|&nbsp; Lua 5.4 &nbsp;|&nbsp; Linux · Docker
</p>

<p align="center">
  <a href="https://hub.docker.com/r/amigniter/sip-realtime-ai">
    <img src="https://img.shields.io/docker/pulls/amigniter/sip-realtime-ai?logo=docker&label=Docker%20pulls" alt="Docker pulls">
  </a>
  <a href="https://hub.docker.com/r/amigniter/sip-realtime-ai/tags">
    <img src="https://img.shields.io/docker/v/amigniter/sip-realtime-ai?sort=semver&logo=docker&label=Docker" alt="Docker version">
  </a>
</p>

**SIP Realtime AI** is a self-hosted, programmable voice gateway that connects phone calls, browser sessions and native WebSocket audio clients directly to realtime speech-to-speech AI services.

Run all three media transports concurrently in one native Linux service. Route calls, control AI sessions, switch providers, play audio, record calls and monitor live statistics — without requiring FreeSWITCH, Asterisk or a separate media proxy.

Community Edition supports **10 concurrent calls**. Commercial licensing is available for larger deployments.

> This is the official public product repository maintained by AMSOFTSWITCH LTD. It contains product documentation and integration examples; the gateway source code is not included. See [Licensing](#licensing).

## Three transports. One audio pipeline.

<p align="center">
  <img src="assets/architecture.svg" alt="SIP, WebRTC and WebSocket media converge on a native PCM16 audio pipeline, with Lua and EventBus control and six selectable provider integrations." width="100%">
</p>

| Transport | Media | Connect from |
| :--- | :--- | :--- |
| **SIP** | RTP/RTCP, SRTP/SRTCP; Opus, PCMU, PCMA | SIP trunks, PBXs, softphones, telephony apps |
| **WebRTC** | ICE, DTLS-SRTP; Opus, PCMU, PCMA | Browsers, mobile and native WebRTC apps |
| **WebSocket** | WS/WSS; bidirectional PCM16, 8 kHz mono | FreeSWITCH, Asterisk, custom audio clients |

Every call shares a codec-independent PCM16 audio engine. Codecs are processed at the media boundary, while audio resampling, playback, barge-in, recording and AI session management are handled within the gateway.

- **Native media processing:** no mandatory external transcoder or intermediary audio service.
- **Concurrent transports:** SIP, WebRTC and WebSocket calls can coexist in a single deployment.
- **Configurable worker pools:** WebSocket, RTP and playback workers can be tuned independently.
- **SIP DTMF:** bidirectional RFC 4733 telephone events on negotiated RTP/SRTP sessions.
- **Live observability:** per-call statistics for media, playback and AI state across all three transports.

## Your AI provider. Your choice.

| Integration | |
| :--- | :--- |
| **OpenAI** | Realtime API |
| **Google** | Gemini Live |
| **ElevenLabs** | Agents |
| **Microsoft Azure** | Voice Live |
| **xAI** | Grok Voice |
| **Custom backend** | Generic bidirectional WS/WSS provider |

Define named profiles with provider-native configuration, then choose a profile when connecting a call. Use provider-native messages and tool calls, control AI sessions at runtime, and switch providers without tearing down the underlying media session.

Provider conversation state is not automatically transferred when switching. Failover policy is controlled by your application or Lua script.

[AI profiles and provider configuration →](https://modrealtime.ai/docs/sip-realtime-ai#profiles)

## Programmable calls with embedded Lua 5.4

<p align="center">
  <img src="assets/lua-control.svg" alt="Embedded Lua controls SIP routing, call lifecycle, AI session operations, timers, playback and provider-native messages." width="100%">
</p>

Write your own call logic inside the gateway rather than building a mandatory external orchestrator.

```lua
function on_incoming_call(call)
    return "sales"
end

function on_call_started(call)
    log.info("Call started: " .. call.id)
end

function on_ai_ready(call)
    log.info("AI ready: " .. call.id)
end
```

- Accept, reject or route incoming **SIP** calls, including accepting without starting AI.
- Start, stop and replace AI sessions; send text and provider-specific JSON.
- React to provider messages, tool calls, session errors and playback completion.
- Schedule per-call timers with automatic cleanup; define your own retry and fallback behavior.
- Read call statistics, control local WAV playback and send or receive negotiated SIP DTMF.

WebRTC and native WebSocket sessions select their profiles through their respective connection protocols, not through incoming SIP routing. Established calls share lifecycle and control capabilities.

[Lua API documentation →](https://modrealtime.ai/docs/sip-realtime-ai/lua) · [Lua examples](examples/lua/)

## EventBus — real-time monitoring and control

<p align="center">
  <img src="assets/eventbus.svg" alt="One authenticated administrative WebSocket connects an external application to the gateway for commands and responses, subscriptions and streamed events across SIP, WebRTC and WebSocket calls." width="100%">
</p>

The administrative EventBus is a separate WS/WSS interface for external applications. Subscribe to all calls or an individual call, receive lifecycle and filtered provider events, and send commands by call ID.

```json
{"id":"sub-1","command":"subscribe","call_id":"all"}
```

```json
{"id":"stats-1","command":"call.stats","call_id":"<call-id>"}
```

| Monitor | Control |
| :--- | :--- |
| Active calls and call lifecycle | AI start, stop, update, text and interruption |
| Provider messages and transcripts (when emitted) | Hangup and WAV playback |
| Per-call media and playback statistics | Per-call recording |
| AI readiness and playback buffer state | SIP DTMF transmission |

Lua handles local call logic while external applications use EventBus for monitoring, dashboards and remote control. Both can run together.

Use WSS and keep the administrative Bearer token on your trusted server. Audio media and browser signaling use separate connection paths; provider audio payloads are filtered from monitoring messages.

[EventBus API →](https://modrealtime.ai/docs/sip-realtime-ai#ws-control) · [Statistics →](https://modrealtime.ai/docs/sip-realtime-ai#ws-stats) · [EventBus examples](examples/eventbus/)

## Native WebRTC — beyond the browser

Establish audio sessions directly with the gateway, using native WebRTC rather than SIP over WebSocket.

- SDP offer/answer and ICE candidate gathering.
- Encrypted DTLS-SRTP media.
- Opus, PCMU and PCMA.
- Short-lived, single-use session tokens bound to AI profiles.
- Call ownership, Origin filtering and admission controls.

A trusted application backend issues tokens through the administrative EventBus. Browser clients never need the administrative credential.

[Try the browser live demo →](https://modrealtime.ai/live-demo) · [WebRTC signaling guide →](https://modrealtime.ai/docs/sip-realtime-ai/webrtc) · [Integration outline](examples/webrtc/)

## Native connectors for FreeSWITCH & Asterisk

Connect your PBX directly to SIP Realtime AI over WS/WSS — without an additional SIP leg.

| FreeSWITCH | Asterisk |
| :--- | :--- |
| [**mod_realtime_endpoint**](https://github.com/amigniter/mod_realtime_endpoint) | [**chan_realtime_endpoint**](https://github.com/amigniter/chan_realtime_endpoint) |
| Native FreeSWITCH endpoint | Native Asterisk channel driver |
| Bridge or originate | Standard `Dial()` or originate |
| [Dialplan example](examples/freeswitch/) | [Dialplan example](examples/asterisk/) |

Both connectors are separate open-source projects and can also connect to compatible custom WebSocket audio backends.

Trusted native audio clients can connect directly to `/endpoint/<profile>` using WS/WSS and Bearer authentication. This is an **incoming media endpoint**; the generic WebSocket AI provider is a separate **outgoing backend connection**.

[Endpoint integration →](https://modrealtime.ai/docs/sip-realtime-ai#websocket-endpoint) · [Native audio protocol](examples/websocket/)

## Built for real-time media

| Capability | Implementation |
| :--- | :--- |
| **Audio engine** | Full-duplex PCM16 pipeline, native Opus/G.711 codecs, SpeexDSP resampling |
| **Interruption** | Realtime AI playback control and barge-in |
| **SIP media** | Native RTP/RTCP, SRTP/SRTCP, sequence validation and RTCP quality statistics |
| **Playback & recording** | Local PCM16 WAV playback; per-call stereo WAV recording |
| **Control** | Embedded Lua 5.4, administrative EventBus, SIP INFO AI commands |
| **Security** | TLS/WSS, SRTP, DTLS-SRTP, administrative Bearer authentication, admission limits |
| **Deployment** | Native C++17 Linux service; Debian 13 package and systemd integration |

## Get started

### Docker deployment

Deploy SIP Realtime AI on any supported Linux AMD64 host with Docker
and Docker Compose. The official image includes all runtime dependencies
and runs in Community Edition mode with up to 10 concurrent calls.

```bash
git clone https://github.com/amigniter/sip-realtime-ai.git
cd sip-realtime-ai/docker
sudo ./setup.sh
```

Configure your network settings and AI provider in
`config/sip_realtime_ai.xml`, then start the gateway:

```bash
sudo docker compose up -d
```

[Docker Installation Guide →](docker/README.md) · [Docker Hub →](https://hub.docker.com/r/amigniter/sip-realtime-ai)

### Native Linux installation

1. Download the **Debian 13 (amd64)** Community Edition package from the [official downloads page](https://modrealtime.ai/downloads).
2. Install the package using the [installation guide](https://modrealtime.ai/installation), which covers direct packages and the official APT repository.
3. Configure the gateway under `/etc/sip_realtime_ai/`: listener settings, credentials and at least one AI profile.
4. Enable and start the service, then check its status:

```bash
sudo systemctl enable --now sip-realtime-ai
systemctl status sip-realtime-ai
```

5. Connect a SIP client, establish a browser WebRTC session or use an authenticated WebSocket audio endpoint.

Use the [documentation](https://modrealtime.ai/docs/sip-realtime-ai) for network configuration, deployment security and full API details.

## Resources

- [Docker installation guide](docker/README.md)
- [Official Docker image](https://hub.docker.com/r/amigniter/sip-realtime-ai)
- [Product overview](https://modrealtime.ai/sip-realtime-ai)
- [Downloads](https://modrealtime.ai/downloads) and [installation](https://modrealtime.ai/installation)
- [Gateway documentation](https://modrealtime.ai/docs/sip-realtime-ai)
- [Lua scripting API](https://modrealtime.ai/docs/sip-realtime-ai/lua)
- [WebRTC integration and signaling](https://modrealtime.ai/docs/sip-realtime-ai/webrtc)
- [Live demo](https://modrealtime.ai/live-demo)
- [Release notes](CHANGELOG.md)
- [Contact & evaluation](https://modrealtime.ai/contact?product=sip_realtime_ai&subject=evaluation)

## Licensing

SIP Realtime AI is proprietary software developed by **AMSOFTSWITCH LTD**.

- **Community Edition:** free to use within the 10-concurrent-call limit, subject to the applicable product terms.
- **Commercial:** available for deployments beyond the Community Edition limit.
- **Evaluation:** contact us to request a trial license.

This public repository does not distribute or license the proprietary gateway source code. The separate FreeSWITCH and Asterisk connectors have their own open-source licenses.

[Pricing and licensing →](https://modrealtime.ai/pricing) · [Contact →](https://modrealtime.ai/contact) · [Repository notice](NOTICE.md)

---

<p align="center">
  <strong>Native media. Realtime intelligence. Your infrastructure.</strong><br>
  <a href="https://modrealtime.ai">
  <img src="assets/logo.svg" width="160" alt="Logo>modrealtime.ai">
  </a>
</p>
