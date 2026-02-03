local t = Def.ActorFrame {};

t[#t+1] = Def.ActorFrame {
  InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y);

	LoadActor(THEME:GetPathG("Concrete", "bg")) .. {
	};
	
	LoadActor("_sign") .. {
	  OnCommand=cmd(rotationz,15;zoom,1.3;diffusealpha,0;sleep,1;bounceend,0.6;diffusealpha,1;zoom,1;rotationz,-4;);
	};
};
	
	
t[#t+1] = Def.Quad { -- BG
		InitCommand=cmd(Center;diffuse,color("#FFFFFF");zoomto,SCREEN_WIDTH,SCREEN_HEIGHT;);
		OnCommand=cmd(diffusealpha,1;linear,0.8;diffusealpha,0);
	};
	


return t