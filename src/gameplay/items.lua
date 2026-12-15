-- Consumable and usable item definitions.

apple = {
	
	name = "apple",
	
	invoke = function()
		
		menus:add({eat, toss})
		
	end,
	
	effect = function()
		
		player.hp += 2
		
	end
	
}


orange = {
	
	name = "orange",
	
	invoke = function()
		
		menus:add({eat, toss})
		
	end,
	
	effect = function()
		
		player.mp += 2
		
	end
	
}


banana = {
	
	name = "banana",
	
	invoke = function()
		
		menus:add({eat, toss})
		
	end,
	
	effect = function()
		
		player.sp += 2
		
	end
	
}


potion = {
	
	name = "potion",
	
	invoke = function()
		
		menus:add({drink, toss})
		
	end
	
}


