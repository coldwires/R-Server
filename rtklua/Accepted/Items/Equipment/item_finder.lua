item_finder = {
    use = function(player)
		player:sendMinitext("Current weapon: " .. player.gfxWeap)
		player:sendMinitext("Current weapon color: " .. player.gfxWeapC)
    end
}