-- status bar

status = {}

function status:init()
	
	status.timer = 120
	
end


function status:update()
	
	status.timer = max(status.timer-1, 0)
	
	if btn() > 0 then status.timer = 120 end
	
end


function status:draw()
	
	if status.timer == 0 then
		
		rectfill(0, 127-7, 127, 127, 5)
		
		rect(0, 120, 41, 127, 6)
		rect(43, 120, 84, 127, 6)
		rect(86, 120, 127, 127, 6)
		
		local hp = "hp: "..((player.hp > 9) and "" or " ")..player.hp.."/"..((player.maxhp > 9) and "" or " ")..player.maxhp
		
		local mp = "mp: "..((player.mp > 9) and "" or " ")..player.mp.."/"..((player.maxmp > 9) and "" or " ")..player.maxmp
		
		local sp = "sp: "..((player.sp > 9) and "" or " ")..player.sp.."/"..((player.maxsp > 9) and "" or " ")..player.maxsp
		
		print(hp, 3, 127-5, 8)
		print(mp, 46, 127-5, 12)
		print(sp, 89, 127-5, 11)
	
	end
	
end

