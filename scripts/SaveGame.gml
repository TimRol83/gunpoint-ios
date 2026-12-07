if global.Dead=false && global.Editing=false { 

    SetLoopsToReboot()

    if (!variable_instance_exists(oPlayer, "SaveIndex")) oPlayer.SaveIndex=0;
    oPlayer.SaveIndex=oPlayer.SaveIndex+1
    
    oPlayer.Seconds=0
    
    if oPlayer.SaveIndex>5 { file_delete(global.Documents+"Savegames\Save "+string(oPlayer.SaveIndex-5)+".gun") }
    

    game_save(global.Documents+"Savegames\Save "+string(oPlayer.SaveIndex)+".gun")
    game_save(global.Documents+"Savegames\Latest.gun") //Could do this a smarter way with file renaming if it turns out to be slow
    
    RestoreLoopsRebootStatus()
    
//    global.SaveTime[SaveIndex]=global.Time
    
//    oTutorial.Text="Saved: " + string (SaveIndex) + " at: " + string(global.Time)
       
}
