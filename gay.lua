-- gay.lua
-- Entry point: load the pinned animation module, then the FPS Boost UI library.

local ANIMATION_URL = "https://raw.githubusercontent.com/idkshdcs/animation-loading/0956872322e613b4ad0fdd45d87127c5a28c1efb/main-loading.lua"
local LIBRARY_URL = "https://raw.githubusercontent.com/idkshdcs/libarydoeak/edbecffed649b2cbf08c72fc57d347a31d5d35b3/main-libary.lua"
local LIBRARY_BUILD = "edbecffed649b2cbf08c72fc57d347a31d5d35b3"
local MAX_ATTEMPTS = 3

local function download(url, label)
    local lastError

    for attempt = 1, MAX_ATTEMPTS do
        local ok, result = pcall(function()
            return game:HttpGet(url)
        end)

        if ok and type(result) == "string" and result ~= "" then
            return result
        end

        lastError = ok and "empty response" or tostring(result)
        if attempt < MAX_ATTEMPTS then
            task.wait(0.35 * attempt)
        end
    end

    error(label .. " download failed after " .. MAX_ATTEMPTS
        .. " attempts: " .. tostring(lastError), 0)
end

local function compile(source, label)
    local chunk, compileError = loadstring(source)
    if not chunk then
        error(label .. " compile failed: " .. tostring(compileError), 0)
    end
    return chunk
end

local ok, err = xpcall(function()
    -- Load the animation from an immutable commit URL.
    local animationSource = download(ANIMATION_URL, "main-loading.lua")
    local animationChunk = compile(animationSource, "main-loading.lua")

    local animationOk, animationModule = pcall(animationChunk)
    if not animationOk then
        error("main-loading.lua initialization failed: " .. tostring(animationModule), 0)
    end
    if type(animationModule) ~= "table" or type(animationModule.Play) ~= "function" then
        error("main-loading.lua returned an invalid animation module", 0)
    end
    _G.__FPSBoostAnimation = animationModule

    -- Keep the library pinned to the known build and reject unexpected content.
    local librarySource = download(LIBRARY_URL, "main-libary.lua")
    if not librarySource:find('tostring(__state.serverDetail or "")', 1, true)
        or not librarySource:find('tostring(__state.ICON_ID)', 1, true) then
        error("STALE LIBRARY RESPONSE: expected build " .. LIBRARY_BUILD, 0)
    end

    print("[gay.lua] verified library build " .. LIBRARY_BUILD)
    local libraryChunk = compile(librarySource, "main-libary.lua")
    libraryChunk()
end, function(message)
    return tostring(message) .. "\\n" .. debug.traceback()
end)

if not ok then
    warn("[gay.lua] " .. tostring(err))
end
