local t = Def.ActorFrame {};

t[#t+1] = Def.ActorFrame {
	LoadActor("_clock") .. {
	InitCommand=cmd(x,SCREEN_RIGHT-5;y,4+20;horizalign,right;vertalign,top;);
	OnCommand=cmd(diffusealpha,0;zoom,0.6;rotationz,10;bounceend,0.5;diffusealpha,1;rotationz,0;zoom,1;);
	OffCommand=cmd(sleep,0.2;bounceend,0.5;diffusealpha,0;zoom,0.6;rotationz,20);
	};
};

-- Content

t[#t+1] = Def.ActorFrame {
LoadFont("_sf collegiate italic 46px") .. {
	Name="HeaderText";
	Text=string.upper( Screen.String("HeaderText") );
	InitCommand=cmd(x,SCREEN_LEFT+13;y,SCREEN_TOP+25+20;horizalign,left;diffuse,color("#000000");strokecolor,color("#FFFFFF");shadowlength,1;);
	OnCommand=cmd(zoomx,1.2;zoomy,1.2;diffusealpha,0;rotationz,-7;decelerate,0.3;diffusealpha,1;zoom,1;rotationz,0;);
	OffCommand=cmd(decelerate,0.2;zoomy,0.6;zoomx,1.1;diffusealpha,0);
	UpdateScreenHeaderMessageCommand=function(self,param)
		self:settext(param.Header);
	end;
	};
};	


-- Stripes
t[#t+1] = Def.ActorFrame {
	Def.Quad {
	InitCommand=cmd(diffuse,color("#000000");zoomto,SCREEN_WIDTH,20;horizalign,left;vertalign,top;x,0;y,0;);
	OnCommand=cmd(addy,-40;linear,0.09;addy,40);
	OffCommand=cmd(sleep,0.4;decelerate,0.13;addy,-40);	
	};
};

return t