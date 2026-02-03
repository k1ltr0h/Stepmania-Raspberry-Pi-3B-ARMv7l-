local t = Def.ActorFrame {};

t[#t+1] = Def.ActorFrame {
	Def.Quad {
	InitCommand=cmd(diffuse,color("#2C2C2C");zoomto,SCREEN_WIDTH,SCREEN_HEIGHT;x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;);
	};
	LoadActor(THEME:GetPathG("_bg", "scaffold")) .. {
		InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;diffusealpha,0.3;rotationz,34;);
	};
	LoadActor(THEME:GetPathG("Menu", "bg")) .. {
		InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;diffusealpha,0.3);
	};
	Def.Quad {
	InitCommand=cmd(diffuse,color("#535353");zoomto,SCREEN_WIDTH,SCREEN_HEIGHT;x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;);
	OnCommand=cmd(fadetop,1);
	};
	
};

return t