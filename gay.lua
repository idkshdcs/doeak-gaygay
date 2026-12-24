-- gay.lua
-- Bootstrap: the UI library loads animation-loading/main.lua itself
-- and starts the animation after its ScreenGui has been created.

local UI_URL = "https://raw.githubusercontent.com/idkshdcs/libarydoeak/refs/heads/main/main.lua"

local function loadRemote(url, label)
    local ok, source = pcall(function()
        return game:HttpGet(url)
    end)
    if not ok then
        error(label .. " download failed: " .. tostring(source), 0)
    end
    if type(source) ~= "string" or source == "" then
        error(label .. " returned an empty response", 0)
    end

    local chunk, compileError = loadstring(source)
    if not chunk then
        error(label .. " compile failed: " .. tostring(compileError), 0)
    end
    return chunk
end

local ok, err = pcall(function()
    -- libarydoeak/main.lua imports animation-loading/main.lua,
    -- then runs the access-key screen and FPS Boost interface.
    local uiChunk = loadRemote(UI_URL, "librarydoeak")
    uiChunk()
end)

if not ok then
    warn("[gay.lua] " .. tostring(err))
end
