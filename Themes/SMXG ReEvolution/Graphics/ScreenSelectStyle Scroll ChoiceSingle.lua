local gc = Var("GameCommand");
local string_name = gc:GetText();
local string_expl = THEME:GetString("StyleType", gc:GetStyle():GetStyleType());
local t = Def.ActorFrame {};

	t[#t+1] = Def.ActorFrame {
		OnCommand=cmd(diffusealpha,0;zoomx,0.75;smooth,0.2;zoomx,1;diffusealpha,1);
		OffCommand=cmd(decelerate,0.2;diffusealpha,0;zoom,0.8);
		LoadActor(THEME:GetPathG("style option", "base")) .. {		
			OnCommand=cmd(diffusealpha,0;zoomx,0.75;smooth,0.2;zoomx,1;diffusealpha,1);
		};
		LoadFont("_zeroes two 48px")..{
			Text=string.upper(string_name);
			InitCommand=cmd(y,-20;x,-246;maxwidth,512;zoom,1;horizalign,left;diffuse,color("#000000"););
		};
		LoadFont("Common Normal")..{
			Text=string.upper(string_expl);
			InitCommand=cmd(y,36;x,-240;maxwidth,512;zoom,1;horizalign,left;diffuse,color("#FFFFFF"););		
		};
	};	
	
return t