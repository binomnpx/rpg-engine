-- actions

eat = {
	
	name = "eat",
	
	invoke = function()
		
		menus:get(1).effect()
		
		messages:add("yum", player.x, player.y)
		
		deli(player.inventory, menus[#menus-1].index+1)
		
		menus:quit()
		
	end
	
}

drink = {
	
	name = "drink",
	
	invoke = function()
		
		messages:add("glug", player.x, player.y)
		
		deli(player.inventory, menus[#menus-1].index+1)
		
		menus:quit()
		
	end
	
}


toss = {
	
	name = "toss",
	
	invoke = function()
		
		local b
		
		for e in all(locations.current.entities) do
			
			if e.x == player.x and e.y == player.y and e.s == 59 then
				b = e
			end
			
		end
		
		if b then
			add(b.inventory, menus:get(1))
		else
			burlaps:add(player.x, player.y, {menus:get(1)})
		end
		
		deli(player.inventory, menus[#menus-1].index+1)
		
		menus:delprev()
		
		menus:close()
		
	end
	
}


search = {
	
	name = "search",
	
	invoke = function()
		
		menus:quit()
		
		menus:add(player.subject.inventory, "inventory")
		
		interact("player searched")
		
	end
	
}


take = {
	
	name = "take",
	
	invoke = function()
		
		if #player.inventory < 10 then
			
			local item = menus:get(1)
			
			messages:add(item.name, player.x, player.y)
			
			add(player.inventory, item)
			
			del(player.subject.inventory, item)
			
			interact("item taken")
		
		else
			
			messages:add("inventory full", player.x, player.y)
			
		end
		
		menus:quit()
		
		interact("player left")
		
	end
	
}


leave = {
	
	name = "leave",
	
	invoke = function()
		
		menus:quit()
		
		interact("player left")
		
	end
	
}


equip = {
	
	name = "equip",
	
	invoke = function()
		
		if menus:get(1).power then
			
			player.hand = menus:get(1)
			
			local missing = true
			
			for a in all(player.attacks) do
				
				if a == attack then
					missing = false
				end
				
			end
			
			if missing then
				add(player.attacks, attack)
			end
			
		else
			
			player.body = menus:get(1)
			
		end
		
		menus:quit()
		
	end
	
}


unequip = {
	
	name = "unequip",
	
	invoke = function()
		
		if menus:get(1).power then
			
			player.hand = nil
			
			del(player.attacks, attack)
			
		else
			
			player.body = nil
			
		end
		
		menus:quit()
		
	end
	
}


scan = {
	
	name = "scan",
	cam_x = nil,
	cam_y = nil,

	invoke = function()
		
		scan.cam_x = cam.x
		scan.cam_y = cam.y
		
		menus:quit()
		
		ctrl.state = "scanning"
		cam.ctrl = "scanning"
		
	end,
	
	draw = function()
		
		if cam.ctrl == "scanning" then
			--[[ ?"\^o0ff☉", 119, 121, 7 ]]
			spr(29, 120, 120)
			pset(123 - flr(scan.cam_x/8) + flr(cam.x/8), 123 - flr(scan.cam_y/8) + flr(cam.y/8), 8)
		end
		
	end
}


talk = {
	
	name = "talk",
	
	invoke = function()
		
		interact("player talked")
		
	end
	
}


open = {
	
	name = "open",
	
	invoke = function()
		
		interact("player opened")
		
		menus:quit()
		
	end
	
}


close = {
	
	name = "close",
	
	invoke = function()
		
		interact("player closed")
		
		menus:quit()
		
	end
	
}


runn = {
	
	name = "run",
	
	invoke = function()
		
		player.running = true
		
		for i = 1, #player.strategies do
			
			if player.strategies[i] == runn then
				
				player.strategies[i] = walk
				
			end
			
		end
		
		menus:quit()
		
	end
	
}


walk = {
	
	name = "walk",
	
	invoke = function()
		
		player.running = false
		
		for i = 1, #player.strategies do
			
			if player.strategies[i] == walk then
				
				player.strategies[i] = runn
				
			end
			
		end
		
		menus:quit()
		
	end
	
}


attack = {
	
	name = "attack",
	
	invoke = function()
		
		attack.range = player.hand.range
		
		target:init(attack)
		
	end,
	
	targeting = function()
		
		local obj
		
		for e in all(locations.current.entities) do
			
			if e.hp and e.x == player.target.x and e.y == player.target.y then
				
				obj = e
				break
				
			end
			
		end
		
		if obj and obj.hp then
			
			messages:add("-"..player.hand.power.." hp", obj.x, obj.y)
			
			damage(obj, {power = player.hand.power})
			
		end
		
		ctrl.state = "player"
		
	end
	
}


teleport = {
	
	name = "teleport",
	
	invoke = function()
		
		target:init(teleport)
		
	end,
	
	range = 6,
	
	targeting = function()
		
		local dx = player.target.x - player.x
		local dy = player.target.y - player.y
		
		player.x = player.target.x
		player.y = player.target.y
		
		notify(player, "moved", {dx = dx, dy = dy})
		
		ctrl.state = "player"
		
	end
	
}


warp = {
	
	name = "warp",
	
	invoke = function()
		
		local warp = player.subject
		
		del(locations.current.entities, player)
		
		locations:load(warp.destination)
		
		add(locations.current.entities, player)
		
		player.x = warp.destination_x
		player.y = warp.destination_y
		
		player.xos = 0
		player.yos = 1
		player.s = player_sprite_front
		
		cam.x = flr(player.x/16)*128
		cam.y = flr(player.y/16)*128
		
		menus:quit()
		
	end
	
}


fireball = {
	
	name = "fireball",
	
	invoke = function()
		
		if player.mp > 0 then
			
			target:init(fireball)
			
		else
			
			messages:add("need mp", player.x, player.y)
			
		end
		
		menus:quit()
		
	end,
	
	range = 5,
	
	targeting = function()
		
		messages:add("fire", player.target.x, player.target.y+1)
		
		player.mp -= 1
		
		local obj
		
		for e in all(locations.current.entities) do
			
			if e.hp and e.x == player.target.x and e.y == player.target.y then
				
				obj = e
				break
				
			end
			
		end
		
		if obj and obj.hp then
			
			messages:add("-5 hp", obj.x, obj.y)
			
			damage(obj, {power = 5})
			
		end
		
		ctrl.state = "player"
		
	end
	
}


start = {
	
	name = "start",
	
	invoke = function()
		
		menus:quit()
	
		combat:init()
		
	end
	
}


pass = {
	
	name = "pass",
	
	invoke = function()
		
		combat:pass()
		
	end
	
}


endd = {
	
	name = "end",
	
	invoke = function()
		
		combat:endd()
		
	end
	
}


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
		
		combat.compute()
		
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
		
		for _ = 1, 5 do
		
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
					
					if bound4(u, v, 0, 0, 15, 15) and
						combat.dijkstra[u][v] and
						combat.dijkstra[u][v] < minimum
					then
						
						minimum = combat.dijkstra[u][v]
						
					end
					
				end
				
				if combat.dijkstra[x][y] < minimum then
					
					combat.dijkstra[x][y] = minimum + 1
					
				end
				
			end
			
		end
		
		end
		
		local string = ""
		
		for i = 0, 15 do
			
			for j = 0, 15 do
				
				if combat.dijkstra[i][j] then
					string = string..tostr(combat.dijkstra[i][j])
				else
					string = string.."NA"
				end
				
				if i+j < 30 then
				string = string..", "
				end
			end
			
		end
		
		printh(string, "dijkstra.txt", true, true)
		
		combat:pass()
		
	end
	
}