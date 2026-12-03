truelove = {
	use = function(player)
		local target
		if player.name == "beans" then
			target = Player("moxa")
		else
			target = Player("beans")
		end 

		player:sendMinitext("You found " .. target.name)
		target:sendMinitext(player.name .. " found you <3")
		local m, x, y = target:getOpenCellApproach()
		player:sendAnimationXY(185, player.x, player.y )
		player:warp(m, x, y)
		player:playSound(22)
		player:sendAction(6, 20)
		player:sendAnimation(137)
	end
}
