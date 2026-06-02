Config = {}

-- Location

Config.SafeZones = {
    [1] = {coord = vector3(-851.22, -1193.74, 5.67), radius = 75.0}, -- hastane
    [2] = {coord = vector3(-21.19, -1120.18, 26.97), radius = 45.0}, -- Galeri
    [3] = {coord = vector3(-1822.5, -1212.6, 13.02), radius = 80.0}, -- İskele
    [4] = {coord = vector3(449.44, -633.07, 34.45), radius = 55.0}, -- başlangıç
    [5] = {coord = vector3(325.56, -210.33, 57.83), radius = 35.0}, -- pinkcage

}

Config.RedZones = {
   [1] = {coord = vector3(5109.68, -5092.59, 0.31), radius = 750.0}, -- Test
   [2] = {coord = vector3(2394.53, 3095.03, 48.15), radius = 70.0}, -- Test
   [3] = {coord = vector3(1518.71, -2131.0, 85.05), radius = 70.0}, -- Test
}

-- Safezone Restrictions

Config.DisableVdm = true -- Close "VDM"
Config.DisableDriveBy = true -- Close "DRİVEBY"
Config.DisablePunching = true -- Close "PUNCH"
Config.DisableFreeAim = true -- Close "AİM"
Config.DisableShooting = true -- Close "SHOOT"
Config.DisableWeapons = true -- Close "WEAPON"
Config.AuthorizedJob = {"police", "ambulance", "security"} -- Jobs without restrictions

-- Speed Limit

Config.LimitSpeed = {
    enabled = false, -- Speed Limit
    speed = 48.0 -- Max Speed Limit
}

-- Notification

Config.SafeZoneNotificationDuration = 7000 -- Notify duration
Config.RedZoneNotificationDuration = 7000 -- Notify duration
Config.SafeZoneEnterTitle = 'DİKKAT' -- Safezone Notify
Config.SafeZoneEnterMessage = 'Şu anda güvenli bölge sınırları içerisindesiniz.' -- Safezone Notify
Config.SafeZoneExitTitle = 'Uyarı' -- Safezone Notify
Config.SafeZoneExitMessage = 'Güvenli bölgeden çıktınız.' -- Safezone Notify
Config.RedZoneEnterTitle = 'DİKKAT' -- Redzone Notify
Config.RedZoneEnterMessage = 'Şu anda Redzone bölgesine girdiniz.' -- Redzone Notify
Config.RedZoneExitTitle = 'Uyarı' -- Redzone Notify
Config.RedZoneExitMessage = 'Redzone bölgesinden çıktınız.' -- Redzone Notify

