-- armor

plate = {
	
	name = "plate",
	
	armor = 1,
	
	invoke = function(self)
		
		if player.body == self then
			
			menus:add({unequip})
			
		else
			
			menus:add({equip, toss})
			
		end
		
	end,
	
	draw = function(px, py)
		
		if player.s == player_sprite_frontleft or player.s == player_sprite_front
		then
			
			local xos = player.flip_x and 2 or 0
			
			line(px+1+xos, py+3, px+4+xos, py+3, 9)
			line(px+2+xos, py+3, px+3+xos, py+3, 10)
			line(px+2+xos, py+4, px+3+xos, py+4, 9)
			line(px+2+xos, py+5, px+3+xos, py+5, 10)
			
		else
			
			local xos = player.flip_x and 1 or 0
			
			pset(px+1+xos, py+3, 9)
			pset(px+5+xos, py+3, 9)
			
		end
		
	end
	
}


