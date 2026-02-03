local t = Def.ActorFrame {};

t[#t+1] = Def.ActorFrame {
	LoadActor(THEME:GetPathG("_transition slice", "a")) .. {
		InitCommand=cmd(horizalign,left;vertalign,bottom;x,SCREEN_LEFT;y,SCREEN_BOTTOM;);
	};	
	LoadActor(THEME:GetPathG("_transition slice", "b")) .. {
		InitCommand=cmd(horizalign,left;vertalign,bottom;x,SCREEN_LEFT+214;y,SCREEN_BOTTOM;);
	};	
	LoadActor(THEME:GetPathG("_transition slice", "c")) .. {
		InitCommand=cmd(horizalign,left;vertalign,bottom;x,SCREEN_LEFT+214*2;y,SCREEN_BOTTOM;);
	};	
	LoadActor(THEME:GetPathG("_transition slice", "d")) .. {
		InitCommand=cmd(horizalign,left;vertalign,bottom;x,SCREEN_LEFT+214*3;y,SCREEN_BOTTOM;);
	};
};

return t