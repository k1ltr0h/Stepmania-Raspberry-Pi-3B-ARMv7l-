local string_name = THEME:GetString("PlayModeMenu", "NonstopTitle");
local string_expl = THEME:GetString("PlayModeMenu", "NonstopExplanation");
local t = Def.ActorFrame {};

	t[#t+1] = Def.ActorFrame {
		OnCommand=cmd(diffusealpha,0;zoomx,0.75;smooth,0.2;zoomx,1;diffusealpha,1);
		OffCommand=cmd(decelerate,0.2;diffusealpha,0;zoom,0.8);
		LoadActor(THEME:GetPathG("style option", "base")) .. {	
			InitCommand=cmd(diffuse,color("#FFC3BA"););
			OnCommand=cmd(diffusealpha,0;zoomx,0.75;smooth,0.2;zoomx,1;diffusealpha,1);
		};
		LoadFont("_zeroes two 48px")..{
			Text=string.upper(string_name);
			InitCommand=cmd(y,-20;x,-246;zoom,1;horizalign,left;diffuse,color("#000000"););
		};
		LoadFont("Common Normal")..{
			Text=string.upper(string_expl);
			InitCommand=cmd(y,36;x,-240;zoom,1;horizalign,left;diffuse,color("#FFFFFF"););		
		};
		 LoadActor(THEME:GetPathG("style option", "inactive")) .. {
			GainFocusCommand=cmd(linear,0.2;diffusealpha,0;);
			LoseFocusCommand=cmd(linear,0.2;diffusealpha,0.6;);			
		};
	};	
	
return t