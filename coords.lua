RegisterCommand("coords", function()
    local playerPed = PlayerPedId()
    local coords = GetEntityCoords(playerPed)
    local show = true

    Citizen.CreateThread(function()
        local displayTime = 5000 -- Time to display coords (milliseconds)
        local endTime = GetGameTimer() + displayTime

        while GetGameTimer() < endTime do
            DrawCoords(coords)
            Citizen.Wait(0)
        end
    end)
end, false)

function DrawCoords(coords)
    local text = string.format("Coords: X: %.2f | Y: %.2f | Z: %.2f", coords.x, coords.y, coords.z)
    SetTextFont(0)
    SetTextProportional(1)
    SetTextScale(0.5, 0.5)
    SetTextColour(255, 255, 255, 255)
    SetTextDropShadow(0, 0, 0, 0,255)
    SetTextEdge(1, 0, 0, 0, 255)
    SetTextDropShadow()
    SetTextOutline()
    SetTextEntry("STRING")
    AddTextComponentString(text)
    DrawText(0.5 - (#text * 0.002), 0.02)
end