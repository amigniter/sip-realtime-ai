# Native WebRTC signaling outline

1. A trusted application backend authenticates its user and requests a short-lived browser token through the administrative EventBus:
   ```json
   {"id":"token-1","command":"webrtc.create_token","profile":"sales","ttl":60}
   ```
2. Return only the temporary token and selected profile to the client, never the administrative credential.
3. Connect the client to `wss://gateway.example.com:8081/webrtc?token=<temporary-token>`.
4. Create an audio-only peer connection and SDP offer. Wait for ICE gathering to complete, then send the complete SDP:
   ```json
   {"id":"offer-1","command":"webrtc.offer","profile":"sales","sdp":"<complete SDP offer>"}
   ```
5. Apply the successful `webrtc.answer` response to the peer connection and keep signaling open for the life of the call.
6. End the client's own call with:
   ```json
   {"id":"hangup-1","command":"hangup","call_id":"<call-id>"}
   ```

Use HTTPS and WSS, configure permitted Origins and ensure the advertised ICE candidates are reachable. Current configuration does not expose STUN/TURN settings, so validate connectivity across NAT and restrictive networks separately.

[Complete WebRTC guide](https://modrealtime.ai/docs/sip-realtime-ai/webrtc)
