if room=Intro { global.FirstMissionTime=floor(oRatings.Time)+1 }
global.LevelComplete=false
if room!=MissionInterface { sound_play(aSubway) }
transition_kind=21
GoToRoom(Ratings)
EndLevelLog()
