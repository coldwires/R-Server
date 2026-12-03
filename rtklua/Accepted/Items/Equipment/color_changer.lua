colorchanger = {
    use = function(player)

        if player.gfxWeapC < 0 then
            player.gfxWeapC = 0
        end
        if player.gfxWeapC > 256 then
            player.gfxWeapC = 0
        end
        
        player.gfxWeapC = player.gfxWeapC + 1
        
        player:sendMinitext("Weapon Color: " .. player.gfxWeapC) --status box message
        player:updateState()
        player:sendStatus()
        
    end
}