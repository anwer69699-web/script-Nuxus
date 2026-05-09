
-- [[ LOADER CONFIG ]]
local ScriptName = "Nuxus"
local Key = "EPBW2ODBIBOMIQZ156CI"
local UserId = 7848132911
local MainScriptUrl = "https://raw.githubusercontent.com/anwer69699-web/NuxusHubs/refs/heads/main/Premium"

if game:GetService("Players").LocalPlayer.UserId ~= UserId then
    game:Players.LocalPlayer:Kick("User Not Whitelisted")
    return
end

print("Loading Nuxus...")

local function loadScript(url)
    local success, result = pcall(function() return game:HttpGet(url) end)
    if success then
        loadstring(result)()
    else
        warn("Error loading script: " .. tostring(result))
    end
end

loadScript(MainScriptUrl)
