-- state specific controls

-- player

ctrl = {}

function ctrl:init()
	
	ctrl.state = "player"
	
end


function ctrl:update()
	
	-- player ---------------------------------------------------------------------------------------------------------
	
	if ctrl.state == "player" then
		
		if btnp(0) then
			-- left
			
			player:move(-1, 0, player_sprite_frontleft, false)
			
		end
		
		if btnp(1) then
			-- right
			
			player:move(1, 0, player_sprite_frontleft, true)
			
		end
		
		if btnp(2) then
			-- up
			
			player:move(0, -1, player_sprite_back)
			
		end
		
		if btnp(3) then
			-- down
			
			player:move(0, 1, player_sprite_front)
			
		end
		
		if btnp(4) then
			-- O
			
			-- open inventory
			
			menus:add(player.inventory)
			
		elseif btnp(5) then
			-- X
			
			local obj
			
			for e in all(locations.current.entities) do
				
				if e.interactions and e.x == player.x + player.xos and e.y == player.y + player.yos then
					
					obj = e
					
				end
				
			end
			
			local actions = {}
			
			if obj then
				
				add(actions, {name = "interact", invoke = function() menus:quit(); menus:add(obj.interactions) end})
				
				player.subject = obj
				
			end
			
			for a in all(player.actions) do
				
				add(actions, a)
				
			end
			
			menus:add(actions)
			
		end
		
	-- menuing ------------------------------------------------------------------------------------------------------
		
	elseif ctrl.state == "menuing" then
		
		-- get current menu
		local menu = menus[#menus]
		
		if btnp(2) then
		-- up
			
			menus[#menus].index = (menu.index-1) % #menu.items
			
		elseif btnp(3) then
		-- down
			
			menus[#menus].index = (menu.index+1) % #menu.items
			
		elseif btnp(4) then
		-- O
			
			menus:close()
			
			if #menus == 0 then
				
				ctrl.state = menus.state
				
				interact("player left")
				
			end
			
		elseif btnp(5) then
		-- X
			
			if #menu.items > 0 then
				
				if menu.type == "inventory" then
					
					menus:add({take, leave})
					
				else
					
					menu.items[menu.index+1]:invoke()
					
				end
				
			end
			
		end
		
	-- scanning -----------------------------------------------------------------------------------------------------------------
		
	elseif ctrl.state == "scanning" then
		
		if #cam.q == 0 then
			
			local x = flr(cam.x/8)
			local y = flr(cam.y/8)
			local q
			
			if btnp(0) then
				x -= 1
				q = 0
			elseif btnp(1) then
				x += 1
				q = 1
			elseif btnp(2) then
				y -= 1
				q = 2
			elseif btnp(3) then
				y += 1
				q = 3
			end
			
			if inrange(x, y, flr(scan.cam_x/8), flr(scan.cam_y/8), 3) then
				
				add(cam.q, q)
				
			end

			if #cam.q > 0 then
				ctrl.state = "camera"
				cam.state = "scanning"

				add(cam.timer, 8)
				cam.dxy = 1
			end
		end

		if ctrl.state != "camera" and btnp(4) then
			local dx = scan.cam_x - cam.x
			local dy = scan.cam_y - cam.y

			if dx != 0 then
				
				add(cam.q, (dx > 0 and 1 or 0))

				add(cam.timer, abs(dx))
				
			end

			if dy != 0 then
				
				add(cam.q, (dy > 0 and 3 or 2))

				add(cam.timer, abs(dy))
				
			end
			
			cam.dxy = 1

			cam.ctrl = "player"
			ctrl.state = "camera"
			
			if dx == 0 and dy == 0 then
				ctrl.state = "player"
			end
		end
	
	-- targeting -----------------------------------------------------------------------------------------------------------------
	
	elseif ctrl.state == "targeting" then
		
		--[[ target.timer = (target.timer + 1) % 1 ]]
		
		--[[ if target.timer == 0 then ]]
			
			target.step = (target.step + 1) % ((player.range*2 + 1)*8)
			
		--[[ end ]]
		
		local x0 = player.target.x
		local y0 = player.target.y
		
		if (btnp(0)) player.target.x -= 1
		if (btnp(1)) player.target.x += 1
		if (btnp(2)) player.target.y -= 1
		if (btnp(3)) player.target.y += 1
		
		if not inrange(player.target.x, player.target.y, player.x, player.y, player.target.action.range) then
			
			player.target.x = x0
			player.target.y = y0
			
		end
		
		if (btnp(4)) ctrl.state = "player"
		
		if (btnp(5) and player.target) player.target.action.targeting() player.targeting = nil
		
	elseif ctrl.state == "combat" then
		
		combat:update()
		
	end
	
end

