# FreeSWITCH connector

Build and load [mod_realtime_endpoint](https://github.com/amigniter/mod_realtime_endpoint) before installing the [example dialplan](realtime-sales.xml) in an appropriate existing dialplan context. Replace the hostname and credential placeholder with your own values, ensure the gateway has a `sales` profile, and use a trusted WSS certificate.

Run `reloadxml` in `fs_cli` and dial 8899. Protect dialplan files containing administrative credentials.

[Gateway integration guide](https://modrealtime.ai/docs/sip-realtime-ai#websocket-endpoint)
