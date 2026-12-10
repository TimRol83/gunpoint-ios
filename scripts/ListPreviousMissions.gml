CenterOnScreen(self.id)
ExtremeLeft=x-460
MissionRight=ExtremeLeft+275
RatingRight=MissionRight+55
TimeRight=RatingRight+55
BadgesRight=TimeRight+325
ExtremeRight=BadgesRight+100
    
OptionTopMost=y-245
LowestOptionPosition=y+160
OptionHeight=30
Margin=10

i=-1

    PreviousMissionBlock(ExtremeLeft,MissionRight,"Mission",true)
    PreviousMissionBlock(MissionRight+Margin,RatingRight,"Rating",true)    
    PreviousMissionBlock(RatingRight+Margin,TimeRight,"Time",true)    
    PreviousMissionBlock(TimeRight+Margin,BadgesRight,"Badges",true)    


for (i=0;i<global.MissionsComplete;i=i+1) {

     PreviousMissionBlock(ExtremeLeft,MissionRight,global.MissionName[i],false)
     PreviousMissionBlock(MissionRight+Margin,RatingRight,global.MissionRating[i],false)    
     PreviousMissionBlock(RatingRight+Margin,TimeRight,global.MissionTime[i],false)    
     PreviousMissionBlock(TimeRight+Margin,BadgesRight,global.MissionBadges[i],false)    
     if PreviousMissionBlock(BadgesRight+Margin,ExtremeRight,"Play",false) {
            
        if mouse_check_button_released(mb_left) && oInventory.ClickedSomething=false {
            oInventory.ClickedSomething=true
            sound_play(aThunk)
            global.Pay=0
            global.CurrentMissionIndex=i
            global.MissionBadges[global.CurrentMissionIndex]=""
            StartMission(global.MissionRoom[i],global.MissionName[i],global.MissionBrief[i])    
        }
        
     }

}

OptionBottomMost=OptionBottom

    
    if mouse_wheel_up() && ScrollPosition<0  { //Don't move everything down unless there's some stuff that's clipped off the bottom.
    
        ScrollPosition=ScrollPosition+OptionHeight+Margin //Move everything down
    
    } else if mouse_wheel_down() && Scrollable=true && OptionBottomMost>LowestOptionPosition { //Don't move everything up unless it's lower than its starting position.

        ScrollPosition=ScrollPosition-OptionHeight-Margin //Move everything up
    
    }
    
    if OptionTopMost+ScrollPosition >= LowestOptionPosition { ScrollPosition=ScrollPosition-OptionHeight-Margin }
    
//draw_sprite(sDotOutline,0,x,y)


