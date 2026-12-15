-- handles collision

collision = {}


function collision:check(actor, dx, dy)
	
	local x = actor.x + dx
	local y = actor.y + dy
	
	for e in all(locations.current.entities) do
		
		if e.collision and e != actor and e.x == x and e.y == y then
			
			return false
			
		end
		
	end
	
	if bound4(x, y, 0, 0, 127, 63) then
		
		return true
		
	end
	
	--[[ return false ]]
	
end



