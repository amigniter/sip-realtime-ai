-- Select a configured profile for incoming SIP calls.
function on_incoming_call(call)
    return "sales"
end

function on_call_started(call)
    log.info("Call started: " .. call.id)
end

function on_ai_ready(call)
    log.info("AI ready: " .. call.id)
end

function on_call_ended(call)
    log.info("Call ended: " .. call.id)
end
