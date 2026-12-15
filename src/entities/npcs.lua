-- npcs

npcs = {}

function npcs:init()
	
	local indices = shuffle(128*64)
	
	for i = 1, 100 do
		
		local x = indices[i] % 128
		local y = flr(indices[i] / 128)
		
		add(locations.current.entities, {
			
			collision = true,
			
			x = x,
			y = y,
			
			s = 32+flr(rnd(3)),
			
			inventory = {apple, orange, banana},
			
			hp = 4,
			
			interactions = {talk, leave},
			
			actions = {pass},
			
			on_interact = function(self, event)
				
				if event == "player talked" then
					
					local msg = rnd({"hey", "yo", "sup"})
					
					messages:add(msg, self.x, self.y)
					
					--[[ add_menu({hi, bye}) ]]
					
					menus:quit()
					
				end
				
			end
			
		})
		
	end
	
end

