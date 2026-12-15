-- handles combat

combat = {}

function combat:init()
	
	local x0 = player.x - (player.x % 16)
	local y0 = player.y - (player.y % 16)
	
	combat.combatants = {}
	
	for e in all(locations.current.entities) do
		
		if e.hp and bound4(e.x, e.y, x0, y0, x0+15, y0+15) then
			
			add(combat.combatants, e)
			
			e.moves = 0
			
		end
		
	end
	
	combat.walls = {}
	
	for e in all(locations.current.entities) do
		
		if not e.hp and e.collision and bound4(e.x, e.y, x0, y0, x0+15, y0+15) then
			
			add(combat.walls, e)
			
		end
		
	end
	
	-- linked list
	for i = 1, #combat.combatants do
		
		combat[combat.combatants[i]] = combat.combatants[(i % #combat.combatants + 1)]
			
	end
	
	subscribe_all(combat.combatants, combat)
	
	combat.timer = 40
	
	combat.current = combat.combatants[1]
	
	combat.compute()
	scare.invoke()
	
	messages:add("hya", combat.current.x, combat.current.y)
	
	ctrl.state = "combat"
	
end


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
			
			if bound4(x, y, 0, 0, 15, 15) and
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


--[[ function combat:compute() ]]
	
	--[[ combat.dijkstra = {} ]]
	
	--[[ local x = player.x % 16 ]]
	--[[ local y = player.y % 16 ]]
	
	--[[ for i = 0, 15 do ]]
		
		--[[ combat.dijkstra[i] = {} ]]
		
	--[[ end ]]
	
	--[[ combat.dijkstra[x][y] = 0 ]]
	
	--[[ local queue = {{x,y}} ]]
	
	--[[ while #queue > 0 do ]]
		
		--[[ for q in all(queue) do ]]
			
			--[[ for ij in all({{-1,0}, {1,0}, {0,-1}, {0,1}}) do ]]
				
				--[[ local u = q[1]+ij[1] ]]
				--[[ local v = q[2]+ij[2] ]]
				
				--[[ if u >= 0 and u <= 15 and v >= 0 and v <= 15 then ]]
					
					--[[ if not combat.dijkstra[u][v] then ]]
						
						--[[ local notawall = true ]]
						
						--[[ for w in all(combat.walls) do ]]
							
							--[[ if w.x == u and w.y == v then ]]
								
								--[[ notawall = false ]]
								
							--[[ end ]]
							
						--[[ end ]]
						
						--[[ if notawall then ]]
							
							--combat.dijkstra[u][v] = combat.dijkstra[u-ij[1]][v-ij[2]] + 1
							
							--[[ add(queue, {u, v}) ]]
							
						--[[ end ]]
						
					--[[ end ]]
				
				--[[ end ]]
				
			--[[ end ]]
			
			--[[ del(queue, q) ]]
			
		--[[ end ]]
		
	--[[ end ]]
	
--[[ end ]]


function combat:update()
	
	combat.timer = max(combat.timer-1, 0)
	
	if combat.timer == 0 then
		
		if combat.current.moves > 0 then
			
			approach.invoke()
			
			combat.timer = 40
			
		else
			
			combat:pass()
			
		end
		
	end
	
end


function combat:on_notify(subject, event, data)
	
	if event == "died" then
		
		for k, v in pairs(combat) do
			
			if v == subject then
				
				combat[k] = combat[subject]
				
				combat[subject] = nil
				
				del(combat.combatants, subject)
				
				break
				
			end
			
		end
		
		if combat[current] == subject then
			
			combat:next()
			
		end
		
	elseif event == "moved" then
		
		subject.moves -= 1
		
		if subject == player then
			
			combat.compute(true)
			
		end
		
	end
	
end


function combat:pass()
	
	if combat.current == player then
		
		menus:quit()
		
		ctrl.state = "combat"
		
	end
	
	messages:add("pass", combat.current.x, combat.current.y)
	
	combat:next()
	
end


function combat:next()
	
	combat.current = combat[combat.current]
	
	combat.current.moves = 5
	
	combat.timer = 60
	
	messages:add("hya", combat.current.x, combat.current.y)
	
	if combat.current == player then
		
		ctrl.state = "player"
		
	end
	
end


function combat:endd()
	
	unsubscribe_all(combat.combatants, combat)
	
	for c in all(combat.combatants) do
		
		combat[c] = nil
		
		c.moves = nil
		
	end
	
	if combat.current == player then
		
		menus:quit()
		
	end
	
	combat.combatants = nil
	
	combat.walls = nil
	
	combat.dijkstra = nil
	
	combat.timer = nil
	
	combat.current = nil
	
end


--[[ function combat:debug1() ]]
	
	--[[ cls() ]]
	
	--[[ for k, v in pairs(combat) do ]]
		
		--[[ print(type(v)) ]]
		
	--[[ end ]]
	
--[[ end ]]

