local x = Def.ActorFrame{
	LoadFont("Common Normal")..{
		Text=ScreenString("Loading Profiles");
		InitCommand=cmd(Center;diffuse,color("1,1,1,1");strokecolor,color("#000000");shadowlength,1;);
		OnCommand=cmd(diffusealpha,0;linear,0.3;diffusealpha,1;);
		OffCommand=cmd(decelerate,0.15;diffusealpha,0);
	};
};

x[#x+1] = Def.Actor {
	BeginCommand=function(self)
		if SCREENMAN:GetTopScreen():HaveProfileToLoad() then self:sleep(1); end;
		self:queuecommand("Load");
	end;
	LoadCommand=function() SCREENMAN:GetTopScreen():Continue(); end;
};

return x;