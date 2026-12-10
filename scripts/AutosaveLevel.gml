global.LevelAutosaves=global.LevelAutosaves+1
SaveLevel("Autosaves\"+string(global.LevelAutosaves))
if global.LevelAutosaves>1 {
    if string_copy(LevelName,0,12)!="(Autosaved) " {  //Don't add (Autosaved) if we've already got that in the name
        NameToSaveAs="(Autosaved) " + LevelName 
    } else { 
        NameToSaveAs=LevelName 
    }  
    SaveLevel(NameToSaveAs)
}
SaveAlpha=1
