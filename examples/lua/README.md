# Lua examples

These snippets illustrate the scripting interface of the installed SIP Realtime AI gateway. They are not standalone Lua applications.

- [Basic SIP routing](routing.lua): select a configured profile.
- [Provider switching](switch-provider.lua): keep the call alive while replacing its AI session.

Enable Lua in the gateway configuration and point the absolute script path at the selected file. The referenced profiles must already exist. Scripts execute in a restricted environment; callbacks should be short and non-blocking.

See the [Lua API documentation](https://modrealtime.ai/docs/sip-realtime-ai/lua) for callbacks, timers, error handling, playback, provider tools and DTMF.
