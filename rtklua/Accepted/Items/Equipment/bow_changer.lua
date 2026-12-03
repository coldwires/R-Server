bowchanger = {
    use = function(player)
        
        
        if player.gfxWeap < 20000 then
            player.gfxWeap = 20000
        end
        if player.gfxWeap > 20137 then
            player.gfxWeap = 20000
        end
        
        player.gfxWeap = player.gfxWeap + 1
        
        player:sendMinitext("Bow: " .. player.gfxWeap)
        player:updateState()
        player:sendStatus()
        
    end
}