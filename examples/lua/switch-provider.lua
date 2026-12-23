-- Demonstration: both "elevenlabs" and "gemini" profiles must exist.
-- The media call remains established; provider conversation state is not transferred.
function on_incoming_call(call)
    return "elevenlabs"
end

function on_call_started(call)
    timer.after(15000, function()
        call:stop_ai()
        timer.after(2000, function()
            if not call:start_ai("gemini") then
                call:hangup()
            end
        end)
    end)
end

function on_ai_ready(call)
    log.info("AI ready: " .. call.id)
end
