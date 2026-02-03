local t = Def.ActorFrame {};

t[#t+1] = Def.ActorFrame {
	Def.Quad {
	InitCommand=cmd(diffuse,color("#B3396A");zoomto,SCREEN_WIDTH,SCREEN_HEIGHT;x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;);
	};
	Def.ActorFrame {
		LoadActor(THEME:GetPathG("_bg", "scaffold")) .. {
			InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;diffusealpha,0.3;SetEffectMode,'EffectMode_Overlay';blend,'WeightedMultiply');
			OnCommand=cmd(spin;effectmagnitude,0,0,5;);
		};
	};
	LoadActor(THEME:GetPathG("Menu", "bg")) .. {
		InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;diffusealpha,0.3;SetEffectMode,'EffectMode_Overlay';blend,'WeightedMultiply');
	};
	Def.Quad {
	InitCommand=cmd(diffuse,color("#B3396A");zoomto,SCREEN_WIDTH,SCREEN_HEIGHT;x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;diffusealpha,0.6;);
	};
};

t[#t+1] = Def.ActorFrame {
	OnCommand=cmd(addx,120;smooth,1.3;addx,-120;);
		LoadActor("_stripe pink a") .. {
			InitCommand=cmd(zoomto,32,1024;x,SCREEN_RIGHT-80;y,SCREEN_CENTER_Y;);
			OnCommand=cmd(customtexturerect,0,0,1,1;texcoordvelocity,0,0.03);
		};
		LoadActor("_stripe blue b") .. {
			InitCommand=cmd(zoomto,32,1024;x,SCREEN_RIGHT-60;y,SCREEN_CENTER_Y;);
			OnCommand=cmd(customtexturerect,0,0,1,1;texcoordvelocity,0,-0.02);
		};		
		LoadActor("_stripe blue c") .. {
			InitCommand=cmd(zoomto,32,1024;x,SCREEN_RIGHT-40;y,SCREEN_CENTER_Y;);
			OnCommand=cmd(customtexturerect,0,0,1,1;texcoordvelocity,0,0.04);
		};
		LoadActor("_stripe blue a") .. {
			InitCommand=cmd(zoomto,32,1024;x,SCREEN_RIGHT-20;y,SCREEN_CENTER_Y;);
			OnCommand=cmd(customtexturerect,0,0,1,1;texcoordvelocity,0,-0.06);
		};
};
t[#t+1] = Def.ActorFrame {
	OnCommand=cmd(addx,-120;smooth,1.3;addx,120;);
		LoadActor("_stripe pink c") .. {
			InitCommand=cmd(zoomto,32,1024;x,SCREEN_LEFT+80;y,SCREEN_CENTER_Y;);
			OnCommand=cmd(customtexturerect,0,0,1,1;texcoordvelocity,0,-0.05);
		};
		LoadActor("_stripe blue c") .. {
			InitCommand=cmd(zoomto,32,1024;x,SCREEN_LEFT+60;y,SCREEN_CENTER_Y;);
			OnCommand=cmd(customtexturerect,0,0,1,1;texcoordvelocity,0,0.06);
		};
		LoadActor("_stripe blue a") .. {
			InitCommand=cmd(zoomto,32,1024;x,SCREEN_LEFT+40;y,SCREEN_CENTER_Y;);
			OnCommand=cmd(customtexturerect,0,0,1,1;texcoordvelocity,0,0.1);
		};
		LoadActor("_stripe blue b") .. {
			InitCommand=cmd(zoomto,32,1024;x,SCREEN_LEFT+20;y,SCREEN_CENTER_Y;);
			OnCommand=cmd(customtexturerect,0,0,1,1;texcoordvelocity,0,-0.04);
		};
};

t[#t+1] = Def.ActorFrame {
	LoadActor("_logo base") .. {
		InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y-40;);
		OnCommand=cmd(rotationz,-13;diffusealpha,0;sleep,0.2;zoomy,1.7;zoomx,1.2;bounceend,0.5;zoom,1;diffusealpha,1;rotationz,0;);
	};
	LoadActor("_logo text") .. {
		InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y-40;);
		OnCommand=cmd(diffusealpha,0;sleep,0.5;smooth,0.4;diffusealpha,1);
	};
};

return t