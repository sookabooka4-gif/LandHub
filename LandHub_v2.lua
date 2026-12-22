
    
  
--[[ 
    LandHub (VaisHub Complete) v2.0 + Auto Ready (Instant Walk) + Auto Farm (Enemies/Toilets) + Aggro-Linked Auto Attack + Auto Reset/Godmode + Auto Button (Q, E, R, T, Y, U, F, G, H, Z, X, C, V, B)
]]

-- [ИЗОЛЯЦИЯ СЕССИИ И СБРОС СТАРЫХ ФУНКЦИЙ ПРИ ПЕРЕЗАПУСКЕ]
local env = (type(getgenv) == "function" and getgenv()) or _G
env.LandHubResetToken = (tonumber(env.LandHubResetToken) or 0) + 1
local currentSessionToken = env.LandHubResetToken

if type(env.LandHubSessionCleanup) == "function" then
    pcall(env.LandHubSessionCleanup)
end

local sessionConnections = {}
local function trackConnection(conn)
    if conn then
        table.insert(sessionConnections, conn)
    end
    return conn
end

env.AutoFarmTurn = false
env.AutoAttackTurn = false
env.AutoReadyTurn = false
env.AutoKeysMasterTurn = false
env.AutoVoteTurn = false
env.OthersEspActive = false
env.MobEspActive = false
env.MeEspActive = false
env.GodModeEnabled = false
env.NoClipEnabled = false
env.FlightEnabled = false
env.AntiLagEnabled = false
env.RemoveVFXEnabled = false

local antiLagEnabled = false
local removeVFXEnabled = false

if env.VaisAntiAfkConnection then
    pcall(function() env.VaisAntiAfkConnection:Disconnect() end)
    env.VaisAntiAfkConnection = nil
end

env.LandHubSessionCleanup = function()
    for _, conn in ipairs(sessionConnections) do
        pcall(function()
            if conn and conn.Connected then
                conn:Disconnect()
            end
        end)
