-- player

player = {}

function player:init()
	
	player.x = 8
	player.y = 8
	player.s = player_sprite_frontleft
	
	-- direction player is facing
	player.xos = -1
	player.yos = 0
	
	player.flip_x = false
	
	player.collision = true
	
	player.inventory = {trident, sword, plate}
	
	-- player.hand = nil
	player.hand_xos = -1
	
	player.actions = {
		{name = "attack", invoke = function() menus:add(player.attacks) end},
		{name = "cast", invoke = function() menus:add(player.magic) end},
		{name = "strategies", invoke = function() menus:add(player.strategies) end},
		{name = "combat", invoke = function() menus:add({start, pass, endd}) end}
	}
	
	player.attacks = {}
	
	player.magic = {fireball}
	
	player.range = 4
	
	player.strategies = {scan, walk, teleport, scare}
	
	--[[ player.subject = nil ]]
	
	player.running = true
	
	player.hp = 5
	player.maxhp = 5
	
	player.mp = 5
	player.maxmp = 5
	
	player.sp = 5
	player.maxsp = 5
	
	player.lp = 0
	player.maxlp = 0
	
	player.dp = 0
	player.maxdp = 0
	
	player.xp = 0
	player.lvl = 0
	
	add(locations.current.entities, player)
	
end


function player:move(dx, dy, s, flip_x)
		
		if player.running or player.xos == dx and player.yos == dy then
			
			move(player, dx, dy)
			
		end
		
		player.xos = dx
		player.yos = dy
		
		player.s = s
		
		if flip_x != nil then
			player.flip_x = flip_x
		end
		
		if s == player_sprite_frontleft then
			
			player.hand_xos = player.flip_x and player_hand_pxl_l or player_hand_pxl_r
			
		elseif player.s == player_sprite_back then
			
			player.hand_xos = player.flip_x and player_hand_pxl_back_flipped or player_hand_pxl_back
			
		else
			
			player.hand_xos = player.flip_x and player_hand_pxl_front_flipped or player_hand_pxl_front
			
		end
		
	end


function player:draw()
	
	-- keep player visible in
	-- current screen before
	-- transitioning
	
	local xos = 0
	local yos = 0
	
	if cam.player_shift and
	cam.timer[1] > 2
	then
		-- camera is moving
		
		for q in all(cam.q) do
			
			if q == 0 then
				
				xos += 8
				
			elseif q == 1 then
				
				xos -= 8
				
			elseif q == 2 then
				
				yos += 8
				
			elseif q == 3 then
				
				yos -= 8
				
			end
			
		end
		
	end
	
	
	local px = player.x * 8 + xos
	local py = player.y * 8 + yos
	
	-- draw player
	
	palt(1, true)
	spr(player.s, px, py, 1, 1, player.flip_x)
	palt(1, false)
	
	
	-- draw hand
	
	if player.hand then
		
		spr(player.hand.s, px+player.hand_xos, py)
		
	end
	
	if player.body and player.body.draw then
		
		player.body.draw(px, py)
		
	end
	
end

