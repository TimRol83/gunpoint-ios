
        if LevelNameValid=true { 
            SaveLevel(LevelName) 
            sound_play(aThunk)
            CurrentAutosave=global.Documents+"Levels\(Autosaved) " + PreviousLevelName + ".lvl" //Do this for both LevelName and PreviousLevelName if this doesn't work
            if file_exists(CurrentAutosave) { file_delete(CurrentAutosave) }
            TextSelected=false
            global.Hotkeys=true
        }
        
