function GetJLineValue(line, pl)
		if line == "Held" then
			return STATSMAN:GetCurStageStats():GetPlayerStageStats(pl):GetHoldNoteScores("HoldNoteScore_Held")
		elseif line == "MaxCombo" then
			return STATSMAN:GetCurStageStats():GetPlayerStageStats(pl):MaxCombo()
		else
			return STATSMAN:GetCurStageStats():GetPlayerStageStats(pl):GetTapNoteScores("TapNoteScore_" .. line)
		end
		return "???"
end

local function ShowStatsPane()
  if GAMESTATE:IsDemonstration() then
    return false
  else
    return GetUserPrefB("UserPrefProtiming" .. ToEnumShortString(player));
  end
end;

paneoffsety = 26;
		
local t = Def.ActorFrame {};
	--P1
	if GAMESTATE:IsHumanPlayer(PLAYER_1) and GetUserPrefB("UserPrefStatsPaneP1") == true then 
	t[#t+1] = Def.ActorFrame {
		InitCommand=cmd(zoom,0.8;x,Center1Player() and SCREEN_RIGHT-110 or SCREEN_CENTER_X;y,SCREEN_CENTER_Y-117;);
		LoadActor(THEME:GetPathG("_gameplay", "display")) .. {
		};
		Def.ActorFrame {
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,-97-2;addy,-78+5;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "W1");
			};
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,-97-2;addy,-78+5+paneoffsety;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "W2");
			};			
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,-97-2;addy,-78+5+paneoffsety*2;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "W3");
			};
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,-97-2;addy,-78+5+paneoffsety*3;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "MaxCombo");
			};
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,3+2;addy,-78+5;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "W4");
			};
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,3+2;addy,-78+5+paneoffsety;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "W5");
			};			
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,3+2;addy,-78+5+paneoffsety*2;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "Miss");
			};
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,3+2;addy,-78+5+paneoffsety*3;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "Held");
			};
		};
		Def.ActorFrame {
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,-3;addy,-75;diffuse,color('#FFFFFF'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('W1', PLAYER_1)) end;
			};
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,-3;addy,-75+paneoffsety;diffuse,color('#FFFFFF'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('W2', PLAYER_1)) end;
			};
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,-3;addy,-75+paneoffsety*2;diffuse,color('#FFFFFF'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('W3', PLAYER_1)) end;
			};
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,-3;addy,-75+paneoffsety*3;diffuse,color('1,1,1,0.4'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('MaxCombo', PLAYER_1)) end;
			};
			-- W4-Miss, Held			
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,97+2;addy,-75;diffuse,color('#FFFFFF'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('W4', PLAYER_1)) end;
			}; 
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,97+2;addy,-75+paneoffsety*1;diffuse,color('#FFFFFF'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('W5', PLAYER_1)) end;
			};
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,97+2;addy,-75+paneoffsety*2;diffuse,color('#FFFFFF'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('Miss', PLAYER_1)) end;
			}; 
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,97+2;addy,-75+paneoffsety*3;diffuse,color('1,1,1,0.4'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('Held', PLAYER_1)) end;
			}; 
		};
		LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(skewx,-0.1;zoom,0.8;horizalign,right;x,97;addy,-75+paneoffsety*4+9;diffuse,BoostColor(ColorLightTone(PlayerColor(PLAYER_1)),1.4);diffusealpha,0.8);
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
            RedrawScoreCommand=function(self)
                local dp = STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_1):GetPercentDancePoints()
                local percent = FormatPercentScore( dp ):sub(1,-2)
                self:settext(percent .. "%")
            end;		
			}; 
	};
	end;
	
	
	--P2
	if GAMESTATE:IsHumanPlayer(PLAYER_2) and GetUserPrefB("UserPrefStatsPaneP2") == true then 
	t[#t+1] = Def.ActorFrame {
		InitCommand=cmd(zoom,0.8;x,Center1Player() and SCREEN_RIGHT-110 or SCREEN_CENTER_X;y,Center1Player() and SCREEN_CENTER_Y-117 or SCREEN_CENTER_Y+139;);
		LoadActor(THEME:GetPathG("_gameplay", "display")) .. {
		};
		Def.ActorFrame {
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,-97-2;addy,-78+5;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "W1");
			};
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,-97-2;addy,-78+5+paneoffsety;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "W2");
			};			
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,-97-2;addy,-78+5+paneoffsety*2;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "W3");
			};
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,-97-2;addy,-78+5+paneoffsety*3;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "MaxCombo");
			};
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,3+2;addy,-78+5;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "W4");
			};
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,3+2;addy,-78+5+paneoffsety;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "W5");
			};			
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,3+2;addy,-78+5+paneoffsety*2;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "Miss");
			};
			LoadFont("_sf collegiate solid 36px") .. { 
				InitCommand=cmd(maxwidth,135;zoom,0.35;horizalign,left;x,3+2;addy,-78+5+paneoffsety*3;diffuse,color('#B1B1B1'););
				Text=THEME:GetString("JudgmentLine", "Held");
			};
		};
		Def.ActorFrame {
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,-3;addy,-75;diffuse,color('#FFFFFF'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('W1', PLAYER_2)) end;
			};
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,-3;addy,-75+paneoffsety;diffuse,color('#FFFFFF'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('W2', PLAYER_2)) end;
			};
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,-3;addy,-75+paneoffsety*2;diffuse,color('#FFFFFF'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('W3', PLAYER_2)) end;
			};
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,-3;addy,-75+paneoffsety*3;diffuse,color('1,1,1,0.4'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('MaxCombo', PLAYER_2)) end;
			};
			-- W4-Miss, Held			
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,97+2;addy,-75;diffuse,color('#FFFFFF'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('W4', PLAYER_2)) end;
			}; 
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,97+2;addy,-75+paneoffsety*1;diffuse,color('#FFFFFF'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('W5', PLAYER_2)) end;
			};
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,97+2;addy,-75+paneoffsety*2;diffuse,color('#FFFFFF'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('Miss', PLAYER_2)) end;
			}; 
			LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(zoom,0.6;horizalign,right;x,97+2;addy,-75+paneoffsety*3;diffuse,color('1,1,1,0.4'););
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
			RedrawScoreCommand=function(self) self:settext(GetJLineValue('Held', PLAYER_2)) end;
			}; 
		};
		LoadFont("_sf collegiate solid 36px") .. { 
			InitCommand=cmd(skewx,-0.1;zoom,0.8;horizalign,right;x,97;addy,-75+paneoffsety*4+9;diffuse,BoostColor(ColorLightTone(PlayerColor(PLAYER_2)),1.4);diffusealpha,0.8);
			OnCommand=cmd(queuecommand,'RedrawScore'); JudgmentMessageCommand=function(self) self:queuecommand("RedrawScore") end;
            RedrawScoreCommand=function(self)
                local dp = STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_2):GetPercentDancePoints()
                local percent = FormatPercentScore( dp ):sub(1,-2)
                self:settext(percent .. "%")
            end;		
			}; 
	};
	end;
	return t