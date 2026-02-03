local t = Def.ActorFrame {};

t[#t+1] = Def.ActorFrame {
	Def.Quad {
	InitCommand=cmd(diffuse,color("#381E29");zoomto,SCREEN_WIDTH,SCREEN_HEIGHT;x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;);
	};
	Def.ActorFrame {
		LoadActor(THEME:GetPathG("_bg", "scaffold")) .. {
			InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;diffusealpha,0.3;SetEffectMode,'EffectMode_Overlay';blend,'WeightedMultiply');
			OnCommand=cmd(rotationz,40;);
		};
	};
	Def.Quad {
	InitCommand=cmd(diffuse,color("#381E29");zoomto,SCREEN_WIDTH,SCREEN_HEIGHT;x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y;diffusealpha,0.6;);
	};
};

return t