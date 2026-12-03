--elixirTeams = {}
--elixirMaps = {3042, 3035, 3036, 3037, 3038, 3039, 3014}
--2590 nag arena x:9 y:4


elixir_host = {
    command_list = function(player, npc)
        local t = {
			graphic = convertGraphic(npc.look, "monster"),
			color = npc.lookColor
		}
		player.npcGraphic = t.graphic
		player.npcColor = t.color
		player.dialogType = 0


        local a = {} 

        table.insert(a, "Open Doors")
        table.insert(a, "Close Doors")
        table.insert(a, "Warp to Nag Arena")
        table.insert(a, "Warp to Hall")
        table.insert(a, "Warp to Center Map")
        table.insert(a, "be a boss")

        menu = player:menuString(
				"<b>Elixir Host\n\nWhat would you like to do?",
				a
			)
        if menu == "Open Doors" then
            elixir_host.open_doors("Elixir")
        elseif menu == "Close Doors" then
            elixir_host.close_doors()
        elseif menu == "Warp to Nag Arena" then
            player:warp(2590,11,3)
            player:sendAnimation(292)
            player:playSound(2)
        elseif menu == "Warp to Hall" then
            player:warp(3042, 10, 5)
            player:sendAnimation(292)
            player:playSound(2)
        elseif menu == "Warp to Center Map" then
            player:warp(player.m, 13, 23)
            player:playSound(2)
        elseif menu == "be a boss" then
            what = player:input("What?")
            elixir.monty_say(1,what)
        elseif menu == "End All Elixir" then

        end

    end,

    open_doors = function(eventid)
        broadcast(-1, "Elixir starting in 15 minutes. Doors are OPEN")
        core.gameRegistry["minigameEventId"] = eventid
        core.gameRegistry["elixirState"] = 1
		core.gameRegistry["elixirStart"] = os.time()
		core.gameRegistry["elixirDye"] = 0
		core.gameRegistry["elixirMap"] = 0
		core.gameRegistry["elixirRedScore"] = 0
		core.gameRegistry["elixirBlueScore"] = 0
		core.gameRegistry["elixirRound"] = 1
		core.gameRegistry["elixirRoundWinner"] = 0

		elixir.setArenaDoors("open")
		elixir.setGameDoors("close")
		elixir.removePrizeNPC()
    end,
    close_doors = function()
        broadcast(
					-1,
					"Elixir doors closed."
				)
        elixir.setArenaDoors("close")
        elixir.clearTeams()
		core.gameRegistry["elixirState"] = 2
		core.gameRegistry["elixirStart"] = os.time()
    end,
}