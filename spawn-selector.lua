-- Single Player Spawn Selector
-- Simplified version for FiveM Single Player mode

local spawnPoints = {
    { x = -269.4, y = -955.3, z = 31.2, heading = 205.8 }, -- Los Santos spawn
    { x = 425.1, y = -979.5, z = 30.7, heading = 90.0 },   -- Alternative spawn
}

local hasSpawned = false

-- Simple spawn function for single player
Citizen.CreateThread(function()
    Citizen.Wait(1000) -- Wait for game to load
    
    if not hasSpawned then
        local spawnPoint = spawnPoints[math.random(#spawnPoints)]
        
        -- Request model
        RequestModel(GetHashKey('mp_m_freemode_01'))
        while not HasModelLoaded(GetHashKey('mp_m_freemode_01')) do
            Citizen.Wait(0)
        end
        
        -- Set player model and position
        SetPlayerModel(PlayerId(), GetHashKey('mp_m_freemode_01'))
        SetEntityCoords(PlayerPedId(), spawnPoint.x, spawnPoint.y, spawnPoint.z, false, false, false, true)
        SetEntityHeading(PlayerPedId(), spawnPoint.heading)
        
        -- Make sure player is visible and not frozen
        FreezeEntityPosition(PlayerPedId(), false)
        SetEntityVisible(PlayerPedId(), true)
        SetPlayerInvincible(PlayerId(), false)
        
        hasSpawned = true
        print('Single Player spawn successful at: ' .. spawnPoint.x .. ', ' .. spawnPoint.y .. ', ' .. spawnPoint.z)
    end
end)