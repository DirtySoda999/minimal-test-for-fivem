-- Ultra minimal server script
print('[MINIMAL-TEST] Server script loaded')

-- Force immediate ready signal
SetTimeout(0, function()
    print('[MINIMAL-TEST] Server ready - forcing completion')
    -- Signal that this resource is fully loaded
    TriggerEvent('onResourceStart', GetCurrentResourceName())
end)

-- Ensure resource reports as started
AddEventHandler('onResourceStart', function(resourceName)
    if resourceName == GetCurrentResourceName() then
        print('[MINIMAL-TEST] Resource fully started and ready!')
    end
end)

-- Handle player connecting
AddEventHandler('playerConnecting', function(name, setKickReason, deferrals)
    print('Player ' .. name .. ' is connecting to server')
end)

-- Handle player joined
AddEventHandler('playerJoining', function(source)
    local playerName = GetPlayerName(source)
    print('Player ' .. playerName .. ' joined the server')
end)

-- Handle player dropped
AddEventHandler('playerDropped', function(reason)
    local playerName = GetPlayerName(source)
    print('Player ' .. playerName .. ' left the server: ' .. reason)
end)

-- Register server commands
RegisterCommand('serverskip', function(source, args, rawCommand)
    if source == 0 then
        print('Server skip command executed from console')
    else
        local playerName = GetPlayerName(source)
        print('Player ' .. playerName .. ' used server skip command')
        TriggerClientEvent('minimal-test:teleport', source, -802.3, 175.0, 72.8)
    end
end, false)

print('Server commands ready: serverskip')
print('=== SERVER SCRIPT LOADED SUCCESSFULLY ===')