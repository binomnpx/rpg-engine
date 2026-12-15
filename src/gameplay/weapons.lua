-- armor

trident = {
	
	name = "trident",
	
	power = 2,
	range = 2,
	
	s = 19,
	
	invoke = function(self)
		
		if player.hand == self then
			
			menus:add({unequip})
			
		else
			
			menus:add({equip, toss})
			
		end
		
	end
	
}


sword = {
	
	name = "sword",
	
	power = 2,
	range = 1,
	
	s = 20,
	
	invoke = trident.invoke
	
}