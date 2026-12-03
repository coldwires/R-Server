elixirwarp = {
    cast = async(function(player)
        player:playSound(29)
		player:sendAnimation(266)
		player:sendAction(6, 20)

        player:setAether("elixirwarp", 20000)
    
    end)
}