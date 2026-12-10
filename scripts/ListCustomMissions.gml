TopOptionPosition=OptionTop
LowestOptionPosition=TopOptionPosition+420

CustomLevel[0]=file_find_first("Levels\*.lvl",0) //Are there any custom levels?

if CustomLevel[0]!="" { //If there are

    i=0
    OptionTop=OptionTop+ScrollPosition
    Scrollable=false
    
    do {
    
        CustomLevel[i]=string_delete(CustomLevel[i],string_length(CustomLevel[i])-3,4) //Trim the filename and store it
        
        if OptionTop>LowestOptionPosition { Scrollable=true } //Did we leave anything off for space reasons?
        
        if OptionTop>=TopOptionPosition && OptionTop<=LowestOptionPosition { //Don't display if off the top
        
            if MenuOptionChosen(string(CustomLevel[i])) { //Show a button with its name on, detect if clicked
                Unpause()
                global.LevelToLoad=CustomLevel[i] //Get ready to load it
                global.Editing=true
                Menu="Main"
                ResetLevelAutosaves()
                GoToRoom(Editor) //Load it
            }
                    
            if OptionColour=c_gray { //Hovering over this file
                DescriptionBubble(view_xview+view_wview/2,view_yview+view_hview,"Click to load, or press DEL to delete (I'll assume you're sure).")
                if keyboard_check_released(vk_delete) {
                    file_delete("Levels\"+CustomLevel[i]+".lvl")
                }
            }
            
        } else {
        
            OptionTop=OptionTop+OptionHeight+Margin //Increment the position to display the next button at even if we didn't display one
        
        }
        
        i=i+1
        
        CustomLevel[i]=file_find_next() //Is there another?
        
    } until CustomLevel[i]="" //If not, stop
    
    if mouse_wheel_up() && ScrollPosition<0  { //Don't move everything down unless there's some stuff that's clipped off the bottom.
    
        ScrollPosition=ScrollPosition+OptionHeight+Margin //Move everything down
    
    } else if mouse_wheel_down() && Scrollable=true { //Don't move everything up unless it's lower than its starting position.

        ScrollPosition=ScrollPosition-OptionHeight-Margin //Move everything up
    
    }
    
    if OptionTop>LowestOptionPosition {OptionTop=LowestOptionPosition}
    
    if Scrollable=true { OptionTop=OptionTop+OptionHeight+Margin }

}
