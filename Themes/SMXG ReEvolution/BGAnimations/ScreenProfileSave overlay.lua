local x = Def.ActorFrame{
	LoadFont("Common Normal")..{
		Text=ScreenString("Saving Profiles");
		InitCommand=cmd(horizalign,left;x,SCREEN_LEFT+75;y,SCREEN_BOTTOM-75;diffuse,color("#FFFFFF");strokecolor,color("#000000");shadowlength,1;zoom,0.75;);
		OnCommand=cmd(diffusealpha,0;linear,0.3;diffusealpha,1;);
		OffCommand=cmd(decelerate,0.15;diffusealpha,0);
	};
};

x[#x+1] = Def.Actor {
	BeginCommand=function(self)
		if SCREENMAN:GetTopScreen():HaveProfileToSave() then self:sleep(1); end;
		self:queuecommand("Load");
	end;
	LoadCommand=function() SCREENMAN:GetTopScreen():Continue(); end;
};

return x;