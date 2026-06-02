local QBCore = exports['qb-core']:GetCoreObject()
local isInSafeZone = {} 
local isInRedZone = {}
local safeZoneNotificationShown = false 
local redZoneNotificationShown = false
local speedLimitSet = false

CreateThread(function()
    while true do
        local player = PlayerId()
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)
        local newSafeZoneState = false 
        local newRedZoneState = false

        -- Safe Zones
        for index, v in pairs(Config.SafeZones) do
            local distance = #(coords - v.coord)
            v.isInSafeZone = distance < v.radius
            isInSafeZone[index] = v.isInSafeZone

            if v.isInSafeZone then
                newSafeZoneState = true 

                if Config.DisableDriveBy then
                    SetPlayerCanDoDriveBy(player, false)
                end
            
                if Config.DisableVdm then
                    Wait(0)
                    local vehList = GetGamePool('CVehicle')
                    for _, vehicle in pairs(vehList) do
                        SetEntityNoCollisionEntity(vehicle, ped, true)
                    end
                end
            
                if Config.LimitSpeed.enabled then
                    local vehicle = GetVehiclePedIsIn(ped, false)
                    if IsEntityAVehicle(vehicle) then
                        local safezonespeed = Config.LimitSpeed.speed / 3.6
                        local maxSpeedMps = safezonespeed * 1.05 
                        SetEntityMaxSpeed(vehicle, maxSpeedMps)
                        speedLimitSet = true
                    end
                end    

                local myJob = QBCore.Functions.GetPlayerData().job.name
                if Config.DisableWeapons and not IsWhitelistedJob(myJob) then
                    SetCurrentPedWeapon(ped, GetHashKey("WEAPON_UNARMED"), true) 
                end
            end
        end

        for index, v in pairs(Config.RedZones) do
            local distance = #(coords - v.coord)
            v.isInRedZone = distance < v.radius
            isInRedZone[index] = v.isInRedZone

            if v.isInRedZone then
                newRedZoneState = true 
            end
        end

        if newSafeZoneState ~= safeZoneNotificationShown then
            if newSafeZoneState then
                exports['ox_lib']:notify({
                    title = Config.SafeZoneEnterTitle,
                    description = Config.SafeZoneEnterMessage,
                    type = 'inform',
                    position = Config.NotificationPosition,
                    duration = Config.SafeZoneNotificationDuration
                })
            else
                exports['ox_lib']:notify({
                    title = Config.SafeZoneExitTitle,
                    description = Config.SafeZoneExitMessage,
                    type = 'warning',
                    position = Config.NotificationPosition,
                    duration = Config.SafeZoneNotificationDuration
                })

                if Config.LimitSpeed.enabled and speedLimitSet then
                    local vehicle = GetVehiclePedIsIn(ped, false)
                    if IsEntityAVehicle(vehicle) then
                        SetEntityMaxSpeed(vehicle, GetVehicleHandlingFloat(vehicle, 'CHandlingData', 'fInitialDriveMaxFlatVel'))
                        speedLimitSet = false
                    end
                end
            end
            safeZoneNotificationShown = newSafeZoneState
        end

        if newRedZoneState ~= redZoneNotificationShown then
            if newRedZoneState then
                exports['ox_lib']:notify({
                    title = Config.RedZoneEnterTitle,
                    description = Config.RedZoneEnterMessage,
                    type = 'inform',
                    position = Config.NotificationPosition,
                    duration = Config.RedZoneNotificationDuration
                })
            else
                exports['ox_lib']:notify({
                    title = Config.RedZoneExitTitle,
                    description = Config.RedZoneExitMessage,
                    type = 'warning',
                    position = Config.NotificationPosition,
                    duration = Config.RedZoneNotificationDuration
                })
            end
            redZoneNotificationShown = newRedZoneState
        end

        Wait(500)
    end
end)

CreateThread(function()
    while true do
        local isInAnySafeZone = false

        for _, v in pairs(isInSafeZone) do
            if v then
                isInAnySafeZone = true
                break
            end
        end

        if isInAnySafeZone then
            if Config.DisablePunching then
                DisableControlAction(0, 140, true)
                DisableControlAction(0, 141, true)
                DisableControlAction(0, 142, true)
            end

            if Config.DisableFreeAim then
                DisableControlAction(0, 25, true)
            end

            if Config.DisableShooting then
                DisablePlayerFiring(PlayerId(), true)
            end
        end

        Wait(0)
    end
end)

for _, v in pairs(Config.SafeZones) do
    local blip = AddBlipForRadius(v.coord.x, v.coord.y, v.coord.z, v.radius)
    SetBlipHighDetail(blip, true)
    SetBlipColour(blip, 2)
    SetBlipAlpha(blip, 128)
end

for _, v in pairs(Config.RedZones) do
    local blip = AddBlipForRadius(v.coord.x, v.coord.y, v.coord.z, v.radius)
    SetBlipHighDetail(blip, true)
    SetBlipColour(blip, 1)
    SetBlipAlpha(blip, 128)
end

function IsWhitelistedJob(job)
    for _, whitelistedJob in pairs(Config.AuthorizedJob) do
        if job == whitelistedJob then
            return true
        end
    end
    return false
end
