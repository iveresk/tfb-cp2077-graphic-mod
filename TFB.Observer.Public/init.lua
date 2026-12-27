local capture

local function log(message)
    print("[TFB Observer] " .. message)
end

local function stopCapture(failed)
    local current = capture
    if not current then return end
    capture = nil

    local ok, closed = pcall(current.file.close, current.file)
    if failed or not ok or not closed then
        log("Recording stopped. The file may be incomplete: " .. current.name)
    else
        log("Saved " .. current.name)
    end
end

local function startCapture()
    local player = Game.GetPlayer()
    if not player or not IsDefined(player) then
        log("Load a save before recording.")
        return
    end

    local stamp = os.date("capture-%Y%m%d-%H%M%S")
    for suffix = 1, 100 do
        local name = stamp .. "-" .. suffix .. ".csv"
        local file = assert(io.open(name, "ab"))
        -- Never truncate a previous recording, even if the clock repeats.
        local size = file:seek("end")
        if size == 0 then
            capture = { file = file, name = name }
            assert(file:write("update_seconds\n"))
            assert(file:flush())
            log("Recording to " .. name)
            return
        end
        file:close()
        if not size then break end
    end
    log("Could not create a new recording. Try again later.")
end

local function toggleCapture()
    if capture then
        stopCapture(false)
    elseif not pcall(startCapture) then
        if capture then
            stopCapture(true)
        else
            log("Could not start recording. Check the mod folder and its permissions.")
        end
    end
end

local function onUpdate(dt)
    if not capture then return end
    if type(dt) ~= "number" or not (dt > 0 and dt < math.huge) then return end

    local file = capture.file
    local ok, written = pcall(file.write, file, dt, "\n")
    if not ok or not written then stopCapture(true) end
end

registerForEvent("onInit", function()
    log("Ready. Assign a recording key in the Cyber Engine Tweaks bindings.")
end)

registerHotkey("tfb_observer_public_toggle", "TFB Observer - Toggle recording", toggleCapture)
registerForEvent("onUpdate", onUpdate)
registerForEvent("onShutdown", function() stopCapture(false) end)
