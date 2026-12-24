-- gay.lua
-- Entry point: load the animation module, then the FPS Boost UI library.

local ANIMATION_URL = "https://raw.githubusercontent.com/idkshdcs/animation-loading/refs/heads/main/main-loading.lua"
local LIBRARY_URL = "https://raw.githubusercontent.com/idkshdcs/libarydoeak/90a6604ec1e76808764187151967f48f9c09e30b/main-libary.lua"
local LIBRARY_BUILD = "90a6604ec1e76808764187151967f48f9c09e30b"

local function loadModule(url, label)
    local ok, source = pcall(function() return game:HttpGet(url) end)
    if not ok then error(label .. " download failed: " .. tostring(source), 0) end
    if type(source) ~= "string" or source == "" then
        error(label .. " returned an empty response", 0)
    end
    local chunk, compileError = loadstring(source)
    if not chunk then error(label .. " compile failed: " .. tostring(compileError), 0) end
    return chunk
end

local ok, err = pcall(function()
    local animationChunk = loadModule(ANIMATION_URL, "main-loading.lua")
    _G.__FPSBoostAnimation = animationChunk()
    if type(_G.__FPSBoostAnimation) ~= "table" then
        error("main-loading.lua did not return an animation module", 0)
    end

    local librarySourceOk, librarySource = pcall(function() return game:HttpGet(LIBRARY_URL) end)
    if not librarySourceOk then error("main-libary.lua download failed: " .. tostring(librarySource), 0) end
    if type(librarySource) ~= "string"
        or not librarySource:find('tostring(__state.serverDetail or "")', 1, true)
        or not librarySource:find('tostring(__state.ICON_ID)', 1, true) then
        error("STALE LIBRARY RESPONSE: expected build " .. LIBRARY_BUILD, 0)
    end
    print("[gay.lua] verified library build " .. LIBRARY_BUILD)
    local libraryChunk, compileError = loadstring(librarySource)
    if not libraryChunk then error("main-libary.lua compile failed: " .. tostring(compileError), 0) end
    libraryChunk()
end)

if not ok then warn("[gay.lua] " .. tostring(err)) end
