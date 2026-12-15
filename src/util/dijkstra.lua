-- dijkstra

approach = {
	
	name = "approach",
	
	invoke = function()
		
		local c = combat.current
		
		local x = c.x % 16
		local y = c.y % 16
		
		local smallest = 99
		local candidates = {}
		
		for ij in all({{-1,0}, {1,0}, {0,-1}, {0,1}}) do
			
			local u = x+ij[1]
			local v = y+ij[2]
			
			if u >= 0 and u <= 15 and v >= 0 and v <= 15 and
				combat.dijkstra[u][v] and
				combat.dijkstra[u][v] <= smallest
			then
				
				smallest = combat.dijkstra[u][v]
				
				add(candidates, ij)
				
			end
			
		end
		
		for can in all(candidates) do
			
			if combat.dijkstra[x+can[1]][y+can[2]] != smallest then
				
				del(candidates, can)
				
			end
			
		end
		
		local dxdy = rnd(candidates)
		
		move(c, dxdy[1], dxdy[2])
		
	end
	
}


scare = {
	
	name = "scare",
	
	invoke = function()
		
		for i = 0, 15 do
			
			for j = 0, 15 do
				
				if combat.dijkstra[i][j] then
					
					combat.dijkstra[i][j] *= -1.2
					
				end
				
			end
			
		end
		
		local tiles = {}
		
		for i = 0, 15 do
			
			for j = 0, 15 do
				
				if combat.dijkstra[i][j] then
					
					add(tiles, {i,j})
					
				end
				
			end
			
		end
		
		
		for i = 1, #tiles do
			
			for j = i+1, #tiles do
				
				if combat.dijkstra[tiles[i][1]][tiles[i][2]] < combat.dijkstra[tiles[j][1]][tiles[j][2]] then
					
					tiles[i], tiles[j] = tiles[j], tiles[i]
					
				end
				
			end
			
		end
		
		for tile in all(tiles) do
			
			local x = tile[1]
			local y = tile[2]
			
			if combat.dijkstra[x][y] then
				
				local minimum = 999
				
				for offsets in all({{-1,0}, {1,0}, {0,-1}, {0,1}}) do
					
					local u = x+offsets[1]
					local v = y+offsets[2]
					
					if u >= 0 and u <= 15 and v >= 0 and v <= 15 and
						combat.dijkstra[u][v] and
						combat.dijkstra[u][v] < minimum
					then
						
						minimum = combat.dijkstra[u][v]
						
					end
					
				end
				
				if combat.dijkstra[x][y] > minimum + 1 then
					
					combat.dijkstra[x][y] = minimum + 1
					
				end
				
			end
			
		end
		
		combat:pass()
		
	end
	
}



function combat:compute()
	
	combat.dijkstra = {}
	local unchanged = {}

	for i = 0, 15 do
		
		combat.dijkstra[i] = {}
		unchanged[i] = {}
		
		for j = 0, 15 do
			
			combat.dijkstra[i][j] = 999
			unchanged[i][j] = true
			
		end
		
	end
	
	for w in all(combat.walls) do
		
		combat.dijkstra[w.x % 16][w.y % 16] = nil
		
	end
	
	local x = player.x % 16
	local y = player.y % 16
	
	combat.dijkstra[x][y] = 0
	
	local queue = {{x, y}}
	
	while #queue > 0 do
		
		local tile = queue[1]
		deli(queue, 1)
		
		local newdist = combat.dijkstra[tile[1]][tile[2]] + 1
		
		for offsets in all({{-1,0}, {1,0}, {0,-1}, {0,1}}) do
			
			local x = tile[1]+offsets[1]
			local y = tile[2]+offsets[2]
			
			if x >= 0 and x <= 15 and y >= 0 and y <= 15 and
				combat.dijkstra[x][y] and
				unchanged[x][y] and
				combat.dijkstra[x][y] > newdist
			then
				
				combat.dijkstra[x][y] = newdist
				unchanged[x][y] = false
				
				add(queue, {x, y})
				
			end
			
		end
		
	end
	
end