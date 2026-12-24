-- gay.lua | FPS Boost bootstrap loader
-- Loads the main UI script from the libarydoeak repository.

local SCRIPT_URL = "https://raw.githubusercontent.com/idkshdcs/libarydoeak/refs/heads/main/main.lua"

local function loadScript()
    assert(type(loadstring) == "function", "loadstring is unavailable in this executor")
    assert(type(game.HttpGet) == "function", "game:HttpGet is unavailable in this executor")

    local source = game:HttpGet(SCRIPT_URL)
    assert(type(source) == "string" and #source > 0, "GitHub returned an empty script")

    local chunk, compileError = loadstring(source)
    assert(chunk, "Could not compile libarydoeak/main.lua: " .. tostring(compileError))

    return chunk()
end

local ok, result = pcall(loadScript)
if not ok then
    warn("[gay.lua] Failed to load FPS Boost: " .. tostring(result))
else
    print("[gay.lua] FPS Boost loader finished.")
end
