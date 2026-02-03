local gc = Var("GameCommand");

return Def.ActorFrame {
	LoadFont("_sf collegiate italic 46px") .. {
		Text=THEME:GetString("ScreenTitleMenu",gc:GetText());
		OnCommand=cmd(shadowlength,1;);
		GainFocusCommand=cmd(stoptweening;linear,0.1;zoom,1;diffuse,color("#E9DF0C"));
		LoseFocusCommand=cmd(stoptweening;linear,0.1;zoom,0.75;diffuse,color("#000000"));
	};
};