-- ...So I realize that I completely ignored almost each and every
-- metrics-bound element this screen could use, but it's okay, right?

local t = Def.ActorFrame {};
-- A very useful table...
local eval_lines = {
	"W1",
	"W2",
	"W3",
	"W4",
	"W5",
	"Miss",
	"Held",
	"MaxCombo"
}

-- And a function to make even better use out of the table.
local function GetJLineValue(line, pl)
	if line == "Held" then
		return STATSMAN:GetCurStageStats():GetPlayerStageStats(pl):GetHoldNoteScores("HoldNoteScore_Held")
	elseif line == "MaxCombo" then
		return STATSMAN:GetCurStageStats():GetPlayerStageStats(pl):MaxCombo()
	else
		return STATSMAN:GetCurStageStats():GetPlayerStageStats(pl):GetTapNoteScores("TapNoteScore_" .. line)
	end
	return "???"
end

-- #################################################
-- That's enough functions; let's get this done.

if STATSMAN:GetCurStageStats():OnePassed() == true then

t[#t+1] = LoadActor("_clear cheer") .. {
        OnCommand=cmd(queuecommand,("Play"));
		PlayCommand=cmd(play;);
};

end;


t[#t+1] =Def.ActorFrame {
	LoadActor("_startex") .. {
		InitCommand=cmd(Center;);
		OnCommand=cmd(zoomto,SCREEN_WIDTH,SCREEN_HEIGHT*0.89;customtexturerect,0,0,SCREEN_WIDTH*4/256,SCREEN_HEIGHT*4/256;texcoordvelocity,-0.4,0.4;);
	};
};

-- Shared portion.
local mid_pane = Def.ActorFrame {
	-- Song/course banner.
	Def.ActorFrame {
		InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y-10;);
		OnCommand=cmd(diffusealpha,0;addy,13;sleep,0.5;linear,0.4;addy,-13;diffusealpha,1;);
	LoadActor("_jacket shell") .. {
		InitCommand=cmd(zoom,0.55);
	};
	Def.Sprite {
		name="SongJacket";
		OnCommand=cmd(playcommand,"Set");
		CurrentSongChangedMessageCommand=cmd(playcommand,"Set");
		CurrentCourseChangedMessageCommand=cmd(playcommand,"Set");
		SetCommand=function(self)
		local target = GAMESTATE:IsCourseMode() and GAMESTATE:GetCurrentCourse() or GAMESTATE:GetCurrentSong()
							if target then
								if GAMESTATE:IsCourseMode() == false then
									if target:HasJacket() == true then
										self:Load(target:GetJacketPath())
										self:scaletoclipped(246,246)
									elseif target:HasBackground() == true then
										self:Load(target:GetBackgroundPath())
										self:scaletoclipped(246,246)
									elseif target:HasBanner() == true then
										self:Load(target:GetBannerPath())
										self:scaletoclipped(256,80)
									elseif target:HasBanner() == false then
										self:Load(THEME:GetPathG("Common fallback", "jacket"))
										self:scaletoclipped(246,246)
									end
								else
									if target:HasBanner() == true then
										self:Load(target:GetBannerPath())
										self:scaletoclipped(256,80)
									elseif target:HasBanner() == false then
										self:Load(THEME:GetPathG("Common fallback", "jacket"))
										self:scaletoclipped(246,246)
									end
								end;
							else
								self:Load(THEME:GetPathG("Common fallback", "jacket"))
							end
					end;
		};
	};
};


-- Text that's slapped on top of the banner frame.
if not GAMESTATE:IsCourseMode() then
	mid_pane[#mid_pane+1] = LoadActor(THEME:GetPathG("ScreenEvaluation", "StageDisplay")) .. {
		InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y-160;visible,not GAMESTATE:IsCourseMode(););
	    OnCommand=function(self)
			self:rotationz(15):zoom(0.5):diffusealpha(0):sleep(0.2):bouncebegin(0.5):diffusealpha(1):zoom(0.7):rotationz(0):bounceend(0.5):zoom(0.6);
		end;
	}
	
	mid_pane[#mid_pane+1] = Def.ActorFrame {
	InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_CENTER_Y+160;visible,not GAMESTATE:IsCourseMode(););
	OnCommand=cmd(diffusealpha,0;sleep,1;decelerate,0.3;diffusealpha,1);
		LoadFont("Common normal") .. {
			  InitCommand=cmd(horizalign,center;zoom,0.75;addy,-8;maxwidth,400;diffuse,color("#000000");shadowlength,1;);
			  OnCommand=cmd(finishtweening;playcommand,"Set");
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
			  InitCommand=cmd(horizalign,center;zoom,0.5;addy,-6;maxwidth,520;diffuse,color("#000000");shadowlength,1;);
			  OnCommand=cmd(finishtweening;playcommand,"Set");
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
			  InitCommand=cmd(horizalign,center;zoom,0.5;addy,10;maxwidth,520;diffuse,color("#000000");shadowlength,1;);
			  OnCommand=cmd(finishtweening;playcommand,"Set");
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
	
else
	mid_pane[#mid_pane+1] = Def.BitmapText {
		Font="Common Normal",
		InitCommand=function(self)
			local course = GAMESTATE:GetCurrentCourse()
			self:settext(( course:GetDisplayFullTitle() ))
			self:x(_screen.cx):y(_screen.cy+170):diffuse(color("#000000")):zoom(0.75):shadowlength(1)
		end,
		OnCommand=cmd(diffusealpha,0;sleep,1;decelerate,0.3;diffusealpha,1);
	}
end

t[#t+1] = mid_pane

-- #################################################
-- Player stats and labels 
if GAMESTATE:IsHumanPlayer(PLAYER_1) then 
	local p1evalx = SCREEN_CENTER_X-425
	local p1evaly = SCREEN_TOP+140
	local eval_offset = 44
	local p_grade = STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_1):GetGrade()
		
	t[#t+1] = Def.ActorFrame {
		LoadActor(THEME:GetPathG("_grade", "pane")) .. {
			InitCommand=cmd(horizalign,left;x,p1evalx;y,p1evaly);
		};
		LoadActor(THEME:GetPathG("GradeDisplay", "Grade " .. p_grade)) .. {
			InitCommand=cmd(zoom,0.7;horizalign,left;x,p1evalx+10;y,p1evaly);
			OnCommand=cmd(zoomy,0.5;diffusealpha,0;sleep,0.7;decelerate,0.2;zoomy,0.7;diffusealpha,1);
		},
	};
	
	-- Stage award P1
	t[#t+1] = Def.ActorFrame {
		LoadActor(THEME:GetPathS("_eval","award")) .. {
				OnCommand=cmd(sleep,1.1;queuecommand,'AwardSound';);
				AwardSoundCommand=function(self)
					if STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_1):GetStageAward() and not STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_1):GetFailed() then
						self:play()
					end;
				end;
			};
		LoadFont("Evaluation Award") .. {
			InitCommand=cmd(visible,GAMESTATE:IsHumanPlayer(PLAYER_1);horizalign,center;x,p1evalx+99;y,p1evaly-40;zoom,1.0;diffuse,color("#000000");strokecolor,color("#FFFFFF");maxwidth,300;playcommand,"Set";);
			OnCommand=cmd(visible, not STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_1):GetFailed();zoom,0.9;diffusealpha,0;rotationz,14;sleep,1.2;decelerate,0.5;diffusealpha,1;zoom,0.6;rotationz,0;);
			SetCommand=function(self)
			  if STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_1):GetStageAward() then
				self:settext(THEME:GetString( "StageAward", ToEnumShortString(STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_1):GetStageAward())) );
			  end
			end;
		};
	};
	
	for i, v in ipairs(eval_lines) do
	local spacing = 24*i
	local cur_line = "JudgmentLine_" .. v
	
	t[#t+1] = Def.ActorFrame {
		OnCommand=cmd(diffusealpha,0;sleep,0.05*i;linear,0.1;diffusealpha,1);
		LoadActor(THEME:GetPathG("_eval", "line")) .. {
			InitCommand=cmd(horizalign,left;x,p1evalx;y,p1evaly+eval_offset+spacing;);
		};
		LoadFont("ScreenEvaluation line") .. {
			InitCommand=cmd(horizalign,left;zoom,0.5;diffuse,color("#E4E4E4");strokecolor,color("#000000");x,p1evalx+8;y,p1evaly+eval_offset+spacing;settext,string.upper(JudgmentLineToLocalizedString(cur_line)););
		};
		LoadFont("ScreenEvaluation value") .. {
			InitCommand=cmd(horizalign,right;zoom,0.7;diffuse,color("#E4E4E4");strokecolor,color("#000000");x,p1evalx+190;y,p1evaly+eval_offset+spacing);
			OnCommand=function(self)
				self:settext(GetJLineValue(v, PLAYER_1))
			end,
		};
	};
	end;
	
		t[#t+1] = Def.ActorFrame {
		InitCommand=cmd(x,p1evalx+100;y,p1evaly+eval_offset+24*9;horizalign,right;);
		OnCommand=cmd(diffusealpha,0;sleep,0.05*9;linear,0.1;diffusealpha,1);
			LoadActor(THEME:GetPathG("_eval", "line")) .. {
			};
			LoadFont("ScreenEvaluation line") .. {
				InitCommand=cmd(horizalign,left;zoom,0.5;diffuse,Color("White");strokecolor,color("#000000");settext,"DP %";addx,-91;);
			};
			LoadFont("ScreenEvaluation value") .. {
				InitCommand=cmd(horizalign,right;zoom,0.5;diffuse,Color("White");strokecolor,color("#000000");addx,88);
				OnCommand=function(self)
					self:settext(FormatPercentScore(STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_1):GetPercentDancePoints()))
				end;
			};
		};
		t[#t+1] = Def.ActorFrame {
		InitCommand=cmd(x,p1evalx+100;y,p1evaly+eval_offset+24*10;horizalign,right;);
		OnCommand=cmd(diffusealpha,0;sleep,0.05*10;linear,0.1;diffusealpha,1);
			LoadActor(THEME:GetPathG("_small eval", "line")) .. {
			};
			LoadFont("Common Normal") .. {
				InitCommand=cmd(horizalign,left;zoom,0.5;diffuse,Color("White");settext,"SCORE";addx,-91;addy,-2);
			};
			LoadFont("ScreenEvaluation value") .. {
				InitCommand=cmd(horizalign,right;zoom,0.5;diffuse,Color("White");strokecolor,color("#000000");addy,-3;addx,44);
				OnCommand=function(self)
					self:settext(STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_1):GetScore())
				end;
			};
		};
		-- StepsDisplay
		if GAMESTATE:IsCourseMode() == false then
		t[#t+1] =Def.ActorFrame {
			InitCommand=cmd(horizalign,center;zoom,0.5;rotationz,5;x,SCREEN_CENTER_X-120;y,p1evaly+eval_offset+24*10+5;);
			OnCommand=cmd(diffusealpha,0;rotationz,10;sleep,1;bounceend,0.4;diffusealpha,1;rotationz,5);
			LoadActor("_steps banner") .. {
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
			LoadFont("ScreenEvaluation value") .. {
				OnCommand=cmd(playcommand,"Set";);
				InitCommand=cmd(horizalign,center;zoom,1;diffuse,Color("White");diffusealpha,0.8;maxwidth,200;);
				CurrentStepsP1ChangedMessageCommand=cmd(playcommand,"Set";);
				ChangedLanguageDisplayMessageCommand=cmd(playcommand,"Set";);
				SetCommand=function(self)
				steps_data = GAMESTATE:GetCurrentSteps(PLAYER_1)
				local song = GAMESTATE:GetCurrentSong();
				  if song then
					if steps_data ~= nil then
					  local st = steps_data:GetStepsType();
					  local diff = steps_data:GetDifficulty();
					  local courseType = GAMESTATE:IsCourseMode() and SongOrCourse:GetCourseType() or nil;
					  local cdp1 = GetCustomDifficulty(st, diff, courseType);
					  self:settext(string.upper(THEME:GetString("CustomDifficulty",ToEnumShortString(diff))) .. "  " .. steps_data:GetMeter());
					else
					  self:settext("")
					end
				  else
					self:settext("")
				  end
				end
				};
		};
		end;
end;

if GAMESTATE:IsHumanPlayer(PLAYER_2) then 
	local p2evalx = SCREEN_CENTER_X+150+81-5
	local p2evaly = SCREEN_TOP+140
	local eval_offset = 44
	local p_grade = STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_2):GetGrade()
		
	t[#t+1] = Def.ActorFrame {
		LoadActor(THEME:GetPathG("_grade", "pane")) .. {
			InitCommand=cmd(horizalign,left;x,p2evalx;y,p2evaly);
		};
		LoadActor(THEME:GetPathG("GradeDisplay", "Grade " .. p_grade)) .. {
			InitCommand=cmd(zoom,0.7;horizalign,left;x,p2evalx+10;y,p2evaly);
			OnCommand=cmd(zoomy,0.5;diffusealpha,0;sleep,0.7;decelerate,0.2;zoomy,0.7;diffusealpha,1);
		},
	};
	-- Stage award P2
	t[#t+1] = Def.ActorFrame {
		LoadActor(THEME:GetPathS("_eval","award")) .. {
				OnCommand=cmd(sleep,1.1;queuecommand,'AwardSound';);
				AwardSoundCommand=function(self)
					if STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_2):GetStageAward() and not STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_2):GetFailed() then
						self:play()
					end;
				end;
			};
		LoadFont("Evaluation Award") .. {
			InitCommand=cmd(visible,GAMESTATE:IsHumanPlayer(PLAYER_2);horizalign,center;x,p2evalx+98;y,p2evaly-40;zoom,1.0;diffuse,color("#000000");strokecolor,color("#FFFFFF");maxwidth,300;playcommand,"Set";);
			OnCommand=cmd(visible, not STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_2):GetFailed();zoom,0.9;diffusealpha,0;rotationz,14;sleep,1.2;decelerate,0.5;diffusealpha,1;zoom,0.6;rotationz,0;);
			SetCommand=function(self)
			  if STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_2):GetStageAward() then
				self:settext(THEME:GetString( "StageAward", ToEnumShortString(STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_2):GetStageAward())) );
			  end
			end;
		};
	};
	
	for i, v in ipairs(eval_lines) do
	local spacing = 24*i
	local cur_line = "JudgmentLine_" .. v
	
	t[#t+1] = Def.ActorFrame {
		OnCommand=cmd(diffusealpha,0;sleep,0.05*i;linear,0.1;diffusealpha,1);
		LoadActor(THEME:GetPathG("_eval", "line")) .. {
			InitCommand=cmd(horizalign,left;x,p2evalx;y,p2evaly+eval_offset+spacing;);
		};
		LoadFont("ScreenEvaluation line") .. {
			InitCommand=cmd(horizalign,left;zoom,0.5;diffuse,color("#E4E4E4");strokecolor,color("#000000");x,p2evalx+8;y,p2evaly+eval_offset+spacing;settext,string.upper(JudgmentLineToLocalizedString(cur_line)););
		};
		LoadFont("ScreenEvaluation value") .. {
			InitCommand=cmd(horizalign,right;zoom,0.7;diffuse,color("#E4E4E4");strokecolor,color("#000000");x,p2evalx+190;y,p2evaly+eval_offset+spacing);
			OnCommand=function(self)
				self:settext(GetJLineValue(v, PLAYER_2))
			end,
		};
	};
	end;
	
		t[#t+1] = Def.ActorFrame {
		InitCommand=cmd(x,p2evalx+100;y,p2evaly+eval_offset+24*9;horizalign,right;);
		OnCommand=cmd(diffusealpha,0;sleep,0.05*9;linear,0.1;diffusealpha,1);
			LoadActor(THEME:GetPathG("_eval", "line")) .. {
			};
			LoadFont("ScreenEvaluation line") .. {
				InitCommand=cmd(horizalign,left;zoom,0.5;diffuse,Color("White");strokecolor,color("#000000");settext,"DP %";addx,-91;);
			};
			LoadFont("ScreenEvaluation value") .. {
				InitCommand=cmd(horizalign,right;zoom,0.5;diffuse,Color("White");strokecolor,color("#000000");addx,88);
				OnCommand=function(self)
					self:settext(FormatPercentScore(STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_2):GetPercentDancePoints()))
				end;
			};
		};
		t[#t+1] = Def.ActorFrame {
		InitCommand=cmd(x,p2evalx+100;y,p2evaly+eval_offset+24*10;horizalign,right;);
		OnCommand=cmd(diffusealpha,0;sleep,0.05*10;linear,0.1;diffusealpha,1);
			LoadActor(THEME:GetPathG("_small eval", "line")) .. {
			};
			LoadFont("Common Normal") .. {
				InitCommand=cmd(horizalign,left;zoom,0.5;diffuse,Color("White");settext,"SCORE";addx,-91;addy,-2);
			};
			LoadFont("ScreenEvaluation value") .. {
				InitCommand=cmd(horizalign,right;zoom,0.5;diffuse,Color("White");strokecolor,color("#000000");addy,-3;addx,44);
				OnCommand=function(self)
					self:settext(STATSMAN:GetCurStageStats():GetPlayerStageStats(PLAYER_2):GetScore())
				end;
			};
		};
		
	-- StepsDisplay
		if GAMESTATE:IsCourseMode() == false then
		t[#t+1] =Def.ActorFrame {
			InitCommand=cmd(horizalign,center;zoom,0.5;rotationz,5;x,SCREEN_CENTER_X+120;y,p2evaly+eval_offset+24*10+5;);
			OnCommand=cmd(diffusealpha,0;rotationz,-10;sleep,1;bounceend,0.4;diffusealpha,1;rotationz,-5);
			LoadActor("_steps banner") .. {
				OnCommand=cmd(playcommand,"Set";);
				CurrentStepsP1ChangedMessageCommand=cmd(playcommand,"Set";);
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
			LoadFont("ScreenEvaluation value") .. {
				OnCommand=cmd(playcommand,"Set";);
				InitCommand=cmd(horizalign,center;zoom,1;diffuse,Color("White");diffusealpha,0.8;maxwidth,200;);
				CurrentStepsP1ChangedMessageCommand=cmd(playcommand,"Set";);
				ChangedLanguageDisplayMessageCommand=cmd(playcommand,"Set";);
				SetCommand=function(self)
				steps_data = GAMESTATE:GetCurrentSteps(PLAYER_2)
				local song = GAMESTATE:GetCurrentSong();
				  if song then
					if steps_data ~= nil then
					  local st = steps_data:GetStepsType();
					  local diff = steps_data:GetDifficulty();
					  local courseType = GAMESTATE:IsCourseMode() and SongOrCourse:GetCourseType() or nil;
					  local cdp1 = GetCustomDifficulty(st, diff, courseType);
					  self:settext(string.upper(THEME:GetString("CustomDifficulty",ToEnumShortString(diff))) .. "  " .. steps_data:GetMeter());
					else
					  self:settext("")
					end
				  else
					self:settext("")
				  end
				end
				};
		};	
		end;
end;

-- if gameplay_pause_count > 0 then
	-- t[#t+1]= Def.BitmapText{
		-- Font= "_roboto condensed 24px",
		-- Text= THEME:GetString("PauseMenu", "pause_count") .. ": " .. gameplay_pause_count,
		-- InitCommand=cmd(x,SCREEN_CENTER_X;y,SCREEN_BOTTOM-100+26;);
		-- OnCommand=function(self)
			-- self:diffuse(color("#ffffff")):zoom(0.8);
			-- self:diffusealpha(0):sleep(0.5):smooth(0.3):diffusealpha(1);
		-- end;
		-- OffCommand=cmd(decelerate,0.3;diffusealpha,0);
	-- }
-- end

return t;

