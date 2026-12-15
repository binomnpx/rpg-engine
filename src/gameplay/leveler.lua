-- handles level ups

leveler = {}

function leveler:init()
	
	subscribe(player, leveler)
	
end

function leveler:on_notify(subject, event, data)
	
	if subject == player then
		
		if event == "gainxp" then
			
			if (player.lvl+1)*10 <= player.xp then
				
				messages:add("level up", player.x, player.y)
				
				player.lvl += 1
				
			end
			
		end
		
	end
	
end

