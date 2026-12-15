-- miscellaneous reusable code

function bound4(x, y, x0, y0, x1, y1)
	
	if x >= x0 and x <= x1 and y >= y0 and y <= y1 then
		
		return true
		
	end
	
end


function inrange(x0, y0, x1, y1, range)
	
	if (x0 - x1)^2 + (y0 - y1)^2 <= range^2 + range then
		 
		 return true
		 
	end
	
end

