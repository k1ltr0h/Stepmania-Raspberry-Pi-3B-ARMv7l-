local t = Def.ActorFrame {};
	
t[#t+1] = Def.Quad{
		InitCommand=cmd(FullScreen;diffuse,color("#FFFFFF"));
		OnCommand=cmd(diffusealpha,1;sleep,0.1;decelerate,0.4;diffusealpha,0;);
	};		

t[#t+1] = LoadActor(THEME:GetPathG("Transition Stripe", "B Gray")) .. {
		InitCommand=cmd(Center;rotationz,180;zoomto,SCREEN_WIDTH+300,SCREEN_HEIGHT;);
		OnCommand=cmd(decelerate,0.4;rotationz,270;zoomto,SCREEN_WIDTH+340,SCREEN_WIDTH+350;diffusealpha,0;);
	};			
	
t[#t+1] = LoadActor(THEME:GetPathG("Transition Stripe", "B White")) .. {
		InitCommand=cmd(Center;rotationz,180;zoomto,SCREEN_WIDTH+300,SCREEN_HEIGHT;);
		OnCommand=cmd(decelerate,0.4;rotationz,270;zoomto,SCREEN_WIDTH+340,SCREEN_WIDTH+350;sleep,0.1;diffusealpha,0;);
	};

	
	
return t