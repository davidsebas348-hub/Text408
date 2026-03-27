repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local StarterGui = game:GetService("StarterGui")

-- 🔔 NOTIFICACIÓN (igual a tu estilo)
local function SendNotif(title, text)
    StarterGui:SetCore("SendNotification", {
        Title = title,
        Text = text,
        Duration = 2
    })
end

-- 🔍 NORMALIZAR
local function normalize(str)
    return string.lower(str or "")
end

local targetInput = normalize(getgenv().PLAYER or "")
if targetInput == "" then
    SendNotif("HACK", "NO PLAYER SET")
    return
end

-- 🔍 BUSCAR JUGADOR
local function FindPlayer()
    for _,plr in pairs(Players:GetPlayers()) do
        
        local name = normalize(plr.Name)
        local display = normalize(plr.DisplayName)
        
        if string.find(name, targetInput) 
        or string.find(display, targetInput) then
            return plr
        end
    end
end

local target = FindPlayer()

if not target then
    SendNotif("HACK", "PLAYER NOT FOUND")
    return
end

-- 🔥 ESPERAR CHARACTER
local char = target.Character or target.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

-- 🔥 TU PERSONAJE
local myChar = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local myHRP = myChar:WaitForChild("HumanoidRootPart")

-- 🚀 TP
myHRP.CFrame = hrp.CFrame

-- 🔔 NOTIFICACIÓN ÉXITO
SendNotif("HACK", "TP A "..target.Name)
