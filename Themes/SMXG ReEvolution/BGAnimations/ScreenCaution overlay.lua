local t = Def.ActorFrame {};

-- Text
t[#t+1] = Def.ActorFrame {
	InitCommand=cmd(Center;y,SCREEN_CENTER_Y);
	OnCommand=cmd(addy,-96);
	LoadFont("_sf collegiate italic 46px") .. {
		Text=Screen.String("Caution");
		OnCommand=cmd(diffuse,color("#000000");strokecolor,color("#FFFFFF"););
	};
	LoadFont("Common Normal") .. {
		Text=Screen.String("CautionText");
		InitCommand=cmd(y,128);
		OnCommand=cmd(strokecolor,color("0,0,0,0.5");shadowlength,1;wrapwidthpixels,500);
	};
};
--
return t
