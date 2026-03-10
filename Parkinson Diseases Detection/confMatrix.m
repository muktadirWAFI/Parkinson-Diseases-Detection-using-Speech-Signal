function g = confMatrix(T,P)


g = zeros(2); 

for p = 1:length(T)
	if T(p) == 0 && P(p) == 0
		g(1,1) = g(1,1)+1;
	end
	
	if T(p) == 1 && P(p) == 1
		g(2,2) = g(2,2)+1;
	end
	
	if T(p) == 1 && P(p) == 0
		g(1,2) = g(1,2)+1;
	end
	
	if T(p) == 0 && P(p) == 1
		g(2,1) = g(2,1)+1;
	end	
	
end

g = g'; 

end