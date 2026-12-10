if string(Line[argument0])="Them:" {

    Log("Found a Them: at "+string(argument0)+", setting alarm")
    TheirLine=argument0+1
    CheckDialogueConditionals()
    alarm[0]=ResponseDelayMinimum+ResponseDelay*string_length(Line[argument0+1])/150 //How long they type depends on response length
    
} else if string(Line[argument0])="Me:" {
    
    Log("Found a Me: at "+string(argument0)+", reading in options")
    
    ReadInOptions(argument0)
    
    if Options=0 { //All the options have been said, see if there's something we're meant to do after
        if Line[argument0+7]="After:" {
            GoToDialogueAt(argument0+8)
        }
    }
    
} else if string(Line[argument0])="END SCENE" {

    Log("End scene reached at "+string(argument0))
    
    SceneEnded=true
    
    if room=Epilogue {
        alarm[1]=1
    } else {
        alarm[0]=ResponseDelay
    }
    
}
