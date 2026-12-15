-- targeting

target = {}


function target:init(action)
	
	target.step = 0
	player.target = {x = player.x + player.xos, y = player.y + player.yos, action = action}
	
	menus.state = "targeting"
	menus:quit()
	
end


function target:draw()
	
	if ctrl.state == "targeting" then
		
		local tiles = {}
		
		for i = 0, 15 do
			
			for j = 0, 15 do
				
				if inrange(i, j, player.x % 16, player.y % 16, player.target.action.range) then
					
					add(tiles, {i, j})
					
				end
				
			end
			
		end
		
		for tile in all(tiles) do
			
			--[[ rect(tile[1], tile[2], tile[1]+7, tile[2]+7, 8) ]]
			
			if tile[1] - tile[2] == target.step - (player.range*2 + 1)*4 + player.x - player.y then
				
				spr(23, tile[1]*8+cam.x, tile[2]*8+cam.y)
				
			end
			
		end
		
		local x = player.target.x*8
		local y = player.target.y*8
		
		rect(x,y,x+7,y+7,7)
		
	end
	
end

