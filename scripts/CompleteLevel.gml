if room=Intro { global.FirstMissionTime=floor(oRatings.Time)+1 }
global.LevelComplete=false
if room!=MissionInterface { sound_play(aSubway) }
transition_kind=21

global.Brief=""

if room=IntroFlashback or room=Intro or global.StraightToShop=true {
    GoToRoom(oInventory.NextMission)
} else {
    if room=ActThree2 { 
        Achieve("Complete") 
    } else if room=ActThree1 && global.SidedWithRooke=false {
        Achieve("Free")
    }
    GoToRoom(Ratings)
}

EndLevelLog()
