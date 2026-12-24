-- gay.lua
-- Entry point: load the animation module, then the FPS Boost UI library.

local ANIMATION_URL = "https://raw.githubusercontent.com/idkshdcs/animation-loading/refs/heads/main/main-loading.lua"
local LIBRARY_URL = "https://raw.githubusercontent.com/idkshdcs/libarydoeak/0cf112eb45153e33f6ff7b24bee836f37e4098fc/main-libary.lua"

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

    local libraryChunk = loadModule(LIBRARY_URL, "main-libary.lua")
    libraryChunk()
end)

if not ok then warn("[gay.lua] " .. tostring(err)) end
