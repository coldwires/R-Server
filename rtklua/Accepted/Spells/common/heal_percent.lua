heal_percent = {
    cast = function(player)
        percent = player.maxHealth / 100
        if (player.magic < percent) then
			player:sendMinitext("You do not have enough mana.")
			return
		end

        player.attacker = player.ID
		player:addHealthExtend(percent, 0, 0, 0, 0, 0)
		player.magic = player.magic - percent
		player:playSound(700)
		player:sendAnimation(286)
		player:sendMinitext("You cast Halifax.")
		player:sendStatus()
		player:sendAction(6, 35)
    end
}