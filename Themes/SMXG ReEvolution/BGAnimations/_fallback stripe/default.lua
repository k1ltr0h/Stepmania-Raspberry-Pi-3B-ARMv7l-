local t = Def.ActorFrame {};

t[#t+1] = Def.ActorFrame {
	Def.Quad {
	InitCommand=cmd(diffuse,color("#E4E3E0");zoomto,SCREEN_WIDTH,SCREEN_HEIGHT;x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;);
	};
	LoadActor(THEME:GetPathG("_bg", "scaffold")) .. {
		InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;diffusealpha,0.5);
		OnCommand=cmd(spin;effectmagnitude,0,0,2;);
	};
	LoadActor(THEME:GetPathG("Menu", "bg")) .. {
		InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;diffusealpha,0.6);
	};
	Def.Quad {
	InitCommand=cmd(diffuse,color("#E4E3E0");zoomto,SCREEN_WIDTH,SCREEN_HEIGHT;x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;);
	OnCommand=cmd(fadetop,1);
	};
	LoadActor(THEME:GetPathG("Concrete", "bg")) .. {
		InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;diffusealpha,0.2);
	};
	
};

t[#t+1] = Def.ActorFrame {
	LoadActor(THEME:GetPathG("_slant", "grey")) .. {
		InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;);
	};
};
	
return t;