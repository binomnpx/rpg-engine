-- game state functions

function move(actor, dx, dy)
	
	if collision:check(actor, dx, dy) and (not actor.moves or actor.moves > 0) then
		
		actor.x += dx
		actor.y += dy
		
		notify(actor, "moved", {dx = dx, dy = dy})
		
	end
	
end

