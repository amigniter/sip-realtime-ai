# Administrative EventBus

Connect a trusted server-side application to `wss://gateway.example.com:8081/` with the HTTP header `Authorization: Bearer <token>`. Enable the gateway WebSocket listener, configure its token hash and install a trusted TLS certificate first. Keep certificate verification enabled and never expose this credential in browser code.

Illustrative request messages:

```json
{"id":"list-1","command":"list_calls"}
```
```json
{"id":"sub-1","command":"subscribe","call_id":"all"}
```
```json
{"id":"stats-1","command":"call.stats","call_id":"<call-id>"}
```
```json
{"id":"break-1","command":"break","call_id":"<call-id>"}
```

Replace the call ID with an actual established call ID. The break request interrupts active AI playback. Subscription events may be interleaved with command responses; correlate responses by request ID.

[EventBus documentation](https://modrealtime.ai/docs/sip-realtime-ai#ws-control) · [Statistics](https://modrealtime.ai/docs/sip-realtime-ai#ws-stats)
