GameColor = {
	PlayerColors = {
		PLAYER_1	= color("#2784CC"),
		PLAYER_2	= color("#CC276D"),
	},
	PlayerDarkColors = {
		PLAYER_1	= color("#11456D"),
		PLAYER_2	= color("#5D0D2F"),
	},
	Difficulty = {
		--[[ These are for 'Custom' Difficulty Ranks. It can be very  useful
		in some cases, especially to apply new colors for stuff you
		couldn't before. (huh? -aj) ]]
		Beginner	= color("#419E34"),			-- 
		Easy		= color("#4382E1"),			-- 
		Medium		= color("#D69300"),			-- 
		Hard		= color("#B91736"),			-- 
		Challenge	= color("#AF45DE"),			-- 
		Edit		= color("#CCCCCC"),	-- gray
		Couple		= color("#E51ACE"),			-- 
		Routine		= color("#E5571A"),			-- 
		--[[ These are for courses, so let's slap them here in case someone
		wanted to use Difficulty in Course and Step regions. ]]
		Difficulty_Beginner	= color("#419E34"),		-- green
		Difficulty_Easy		= color("#4382E1"),		-- blue
		Difficulty_Medium	= color("#D69300"),		-- yellow
		Difficulty_Hard		= color("#B91736"),		-- red
		Difficulty_Challenge	= color("#AF45DE"),	-- light blue
		Difficulty_Edit 	= color("#CCCCCC"),		-- gray
		Difficulty_Couple	= color("#E51ACE"),				-- hot pink
		Difficulty_Routine	= color("#E5571A")				-- orange
	},
	Stage = {
		Stage_1st	= color("#000000"),
		Stage_2nd	= color("#000000"),
		Stage_3rd	= color("#000000"),
		Stage_4th	= color("#000000"),
		Stage_5th	= color("#000000"),
		Stage_6th	= color("#000000"),
		Stage_Next	= color("#000000"),
		Stage_Final	= color("#000000"),
		Stage_Extra1	= color("#000000"),
		Stage_Extra2	= color("#000000"),
		Stage_Nonstop	= color("#FFFFFF"),
		Stage_Oni	= color("#FFFFFF"),
		Stage_Endless	= color("#FFFFFF"),
		Stage_Event	= color("#000000"),
		Stage_Demo	= color("#000000")
	},
	Judgment = {
        JudgmentLine_W1     = color("#FFF6DA"),
        JudgmentLine_W2     = color("#F1E1A2"),
        JudgmentLine_W3     = color("#B1EFA9"),
        JudgmentLine_W4     = color("#AFCBDF"),
        JudgmentLine_W5     = color("#CBAEE9"),
        JudgmentLine_Held   = color("#FFFFFF"),
        JudgmentLine_Miss   = color("#F97E7E"),
        JudgmentLine_MaxCombo   = color("#F5EBC8")
	},
};

GameColor.Difficulty["Crazy"] = GameColor.Difficulty["Hard"];
GameColor.Difficulty["Freestyle"] = GameColor.Difficulty["Easy"];
GameColor.Difficulty["Nightmare"] = GameColor.Difficulty["Challenge"];
GameColor.Difficulty["HalfDouble"] = GameColor.Difficulty["Medium"];