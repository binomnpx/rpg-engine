-- handles death

function death(obj)
	
	if obj.hp <= 0 then
		
		if obj.inventory and #obj.inventory then
			
			burlaps:add(obj.x, obj.y, obj.inventory)
			
		end
		
		if obj.xp then
			
			player.xp += obj.xp
			
			notify(player, "gainxp")
			
		end
		
		notify(obj, "died")
		
		del(locations.current.entities, obj)
		
	end
	
end

