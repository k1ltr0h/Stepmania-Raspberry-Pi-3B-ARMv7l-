local t = Def.ActorFrame {};
	
t[#t+1] = Def.Quad{
		InitCommand=cmd(FullScreen;diffuse,color("#000000"));
		OnCommand=cmd(diffusealpha,0;linear,0.3;diffusealpha,0.5;);
	};	
	

t[#t+1] = LoadActor("_left door") .. {
		InitCommand=cmd(horizalign,right;x,SCREEN_LEFT;y,SCREEN_CENTER_Y;);
		OnCommand=cmd(decelerate,0.4;x,SCREEN_CENTER_X;sleep,2;);
	};	
	
t[#t+1] = LoadActor("_right door") .. {
		InitCommand=cmd(horizalign,left;x,SCREEN_RIGHT;y,SCREEN_CENTER_Y;);
		OnCommand=cmd(decelerate,0.4;x,SCREEN_CENTER_X;sleep,2;);
	};	
	
t[#t+1] = LoadActor("_fail") .. {
		InitCommand=cmd(Center);
		OnCommand=cmd(zoom,1.2;diffusealpha,0;rotationz,15;bouncebegin,0.4;rotationz,-6;diffusealpha,1;zoom,1);
	};	
	
t[#t+1] = LoadActor(THEME:GetPathG("Transition Stripe", "A")) .. {
		InitCommand=cmd(Center;zoomto,SCREEN_WIDTH*0.75,0;);
		OnCommand=cmd(sleep,3;accelerate,0.5;rotationz,180;zoomto,SCREEN_WIDTH+300,SCREEN_HEIGHT;);
	};	
	
return t