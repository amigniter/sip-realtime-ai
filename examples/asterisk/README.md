# Asterisk connector

Build and load [chan_realtime_endpoint](https://github.com/amigniter/chan_realtime_endpoint). Add the [example extension](extensions.conf) to your existing dialplan context. Set your gateway address and credential, ensure the gateway has a `sales` profile, use a trusted WSS certificate and protect dialplan credentials.

Run `dialplan reload` in the Asterisk CLI and dial 8899. The leading underscores ensure channel variables are inherited by the outbound endpoint channel.

[Gateway integration guide](https://modrealtime.ai/docs/sip-realtime-ai#websocket-endpoint)
