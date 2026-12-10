if room=Editor {
    SaveGameAs(global.Documents+"Savegames\Editor Save.gun")
    if TextSelected=true {
        SaveAsTypedName()
    } else {
        SaveLevel(LevelName)
        global.Editing=false
        global.LevelToLoad=LevelName
        sound_play(aCrosslinkOff)
        GoToRoom(Editor)    
    }
}
