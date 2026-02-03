local t = Def.ActorFrame {};

	--P1
	t[#t+1] = Def.ActorFrame {
		InitCommand=cmd(visible,GAMESTATE:IsHumanPlayer(PLAYER_1);zoom,0.5;x,Center1Player() and SCREEN_CENTER_X or THEME:GetMetric(Var "LoadingScreen","PlayerP1MiscX");y,SCREEN_TOP+30);
		LoadActor(THEME:GetPathG("LifeBar", "difficulty")) .. {
				OnCommand=cmd(playcommand,"Set";);
				CurrentStepsP1ChangedMessageCommand=cmd(playcommand,"Set";);
				SetCommand=function(self)
						steps_data = GAMESTATE:GetCurrentSteps(PLAYER_1)
						local song = GAMESTATE:GetCurrentSong();
							if song then
								if steps_data ~= nil then
								local st = steps_data:GetStepsType();
								local diff = steps_data:GetDifficulty();
								local cd = GetCustomDifficulty(st, diff);
								self:diffuse(ColorLightTone(CustomDifficultyToColor(cd)));
							end
						end
					end;
		};	
		LoadFont("_sf collegiate solid 36px") .. { 
						InitCommand=cmd(y,5;x,197;zoom,1.25;horizalign,center;diffuse,color("#FFFFFF");diffusealpha,0.75;maxwidth,100;);
						OnCommand=cmd(diffusealpha,0.8;playcommand,"Set";);
						CurrentStepsP1ChangedMessageCommand=cmd(playcommand,"Set";);
						SetCommand=function(self)
								steps_data = GAMESTATE:GetCurrentSteps(PLAYER_1)
								local song = GAMESTATE:GetCurrentSong();
									if song then
										if steps_data ~= nil then
										local st = steps_data:GetStepsType();
										local diff = steps_data:GetDifficulty();
										local cd = GetCustomDifficulty(st, diff);
										self:settext(steps_data:GetMeter())
									end
								end
						end;
		};		
		LoadActor(THEME:GetPathG("LifeBar", "frame")) .. {
		};
	};		
	--P2
	
	t[#t+1] = Def.ActorFrame {
		InitCommand=cmd(visible,GAMESTATE:IsHumanPlayer(PLAYER_2);zoom,0.5;x,Center1Player() and SCREEN_CENTER_X or THEME:GetMetric(Var "LoadingScreen","PlayerP2MiscX");y,SCREEN_TOP+30);
		LoadActor(THEME:GetPathG("LifeBar", "difficulty")) .. {
				OnCommand=cmd(playcommand,"Set";);
				CurrentStepsP2ChangedMessageCommand=cmd(playcommand,"Set";);
				SetCommand=function(self)
						steps_data = GAMESTATE:GetCurrentSteps(PLAYER_2)
						local song = GAMESTATE:GetCurrentSong();
							if song then
								if steps_data ~= nil then
								local st = steps_data:GetStepsType();
								local diff = steps_data:GetDifficulty();
								local cd = GetCustomDifficulty(st, diff);
								self:diffuse(ColorLightTone(CustomDifficultyToColor(cd)));
							end
						end
					end;
		};		
		LoadFont("_sf collegiate solid 36px") .. { 
						InitCommand=cmd(y,5;x,197;zoom,1.25;horizalign,center;diffuse,color("#FFFFFF");diffusealpha,0.75;maxwidth,100;);
						OnCommand=cmd(diffusealpha,0.8;playcommand,"Set";);
						CurrentStepsP1ChangedMessageCommand=cmd(playcommand,"Set";);
						SetCommand=function(self)
								steps_data = GAMESTATE:GetCurrentSteps(PLAYER_2)
								local song = GAMESTATE:GetCurrentSong();
									if song then
										if steps_data ~= nil then
										local st = steps_data:GetStepsType();
										local diff = steps_data:GetDifficulty();
										local cd = GetCustomDifficulty(st, diff);
										self:settext(steps_data:GetMeter())
									end
								end
						end;
		};
		LoadActor(THEME:GetPathG("LifeBar", "frame")) .. {
		};
	};
	
	-- Song info 

	t[#t+1] = Def.ActorFrame {
	InitCommand=cmd(horizalign,center;y,Center1Player() and SCREEN_BOTTOM-30-26 or SCREEN_BOTTOM-30;x,Center1Player() and SCREEN_RIGHT-250 or SCREEN_CENTER_X;);
	OnCommand=cmd(diffusealpha,0;sleep,1;decelerate,0.3;diffusealpha,1);
		LoadFont("Common normal") .. {
			  InitCommand=cmd(horizalign,Center1Player() and left or center;zoom,0.75;addy,-8;maxwidth,400-140;diffuse,color("#000000");strokecolor,color("#FFFFFF");shadowlength,1;);
			  CurrentSongChangedMessageCommand=cmd(finishtweening;playcommand,"Set");
			  CurrentCourseChangedMessageCommand=cmd(finishtweening;playcommand,"Set");
			  ChangedLanguageDisplayMessageCommand=cmd(finishtweening;playcommand,"Set");
			  SetCommand=function(self)
				   local song = GAMESTATE:GetCurrentSong();
				   if song then
						self:settext(song:GetDisplayMainTitle());
						self:playcommand("Refresh");
						if song:GetDisplaySubTitle() ~= "" then
							self:addy(-17);
						end
					else
						self:settext("");
						self:playcommand("Refresh");
				   end
			  end;
		};
		LoadFont("Common normal") .. {
			  InitCommand=cmd(horizalign,Center1Player() and left or center;zoom,0.5;addy,-6;maxwidth,410;diffuse,color("#000000");strokecolor,color("#FFFFFF");shadowlength,1;);
			  CurrentSongChangedMessageCommand=cmd(finishtweening;playcommand,"Set");
			  CurrentCourseChangedMessageCommand=cmd(finishtweening;playcommand,"Set");
			  ChangedLanguageDisplayMessageCommand=cmd(finishtweening;playcommand,"Set");
			  SetCommand=function(self)
				   local song = GAMESTATE:GetCurrentSong();
				   if song then
						self:settext(song:GetDisplaySubTitle());
						self:playcommand("Refresh");
					else
						self:settext("");
						self:playcommand("Refresh");
				   end
			  end;
		};
		LoadFont("Common normal") .. {
			  InitCommand=cmd(horizalign,Center1Player() and left or center;zoom,0.5;addy,10;maxwidth,410;diffuse,color("#000000");strokecolor,color("#FFFFFF");shadowlength,1;);
			  CurrentSongChangedMessageCommand=cmd(finishtweening;playcommand,"Set");
			  CurrentCourseChangedMessageCommand=cmd(finishtweening;playcommand,"Set");
			  ChangedLanguageDisplayMessageCommand=cmd(finishtweening;playcommand,"Set");
			  SetCommand=function(self)
				   local song = GAMESTATE:GetCurrentSong();
				   if song then
						self:settext(song:GetDisplayArtist());
						self:playcommand("Refresh");
					else
						self:settext("");
						self:playcommand("Refresh");
				   end
			  end;
		};
	};
	
	t[#t+1] = LoadActor("panestats");

	return t