-- Locations

locations = {}

function locations:create(width, height)
	
	local location = {
		
		width = width,
		height = height,
		
		draw = map,
		
		entities = {}
		
	}
	
	add(locations, location)
	
	return location
	
end


function locations:init()
	
	locations.current = locations:create(128, 63)
	
end


function locations:load(location)
	
	locations.current = location
	
end

