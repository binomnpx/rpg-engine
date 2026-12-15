-- monsters

monsters = {}

function monsters:init()
	
	local indices = shuffle(128*64)
	
	for i = 1, 33 do
		
		local x = indices[i] % 128
		local y = flr(indices[i] / 128)
		
		add(locations.current.entities, {
			
			collision = true,
			
			x = x,
			y = y,
			
			s = 35,
			
			inventory = {apple, orange, banana},
			
			hp = 4,
			
			xp = 3,
			
			interactions = {talk, leave},
			
			on_interact = function(self, event)
				
				if event == "player talked" then
					
					local msg = rnd({"zzz", "grr", "..."})
					
					messages:add(msg, self.x, self.y)
					
					--[[ add_menu({hi, bye}) ]]
					
					menus:quit()
					
				end
				
			end
			
		})
		
	end
	
end

