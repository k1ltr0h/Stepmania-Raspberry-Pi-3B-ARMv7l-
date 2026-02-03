local t = Def.ActorFrame {};
	
t[#t+1] = Def.Quad{
		InitCommand=cmd(FullScreen;diffuse,color("0,0,0,0"));
		OnCommand=cmd(sleep,3;);
	};	
	
t[#t+1] = LoadActor(THEME:GetPathG("Transition Stripe", "A")) .. {
		InitCommand=cmd(Center;zoomto,SCREEN_WIDTH,0;);
		OnCommand=cmd(sleep,3;accelerate,0.5;rotationz,180;zoomto,SCREEN_WIDTH+300,SCREEN_HEIGHT;);
	};		
	
return t