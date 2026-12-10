//Draw the rating
scr_set_font(fRatings)
scr_draw_text(BarX+BarWidth+20,argument0,argument1)
scr_set_font(fTutorial)

//Save the rating
if room=Ratings && oInventory.FirstRatingsRun=true {

    if argument0=ClientY { 
    
        global.MissionRating[global.CurrentMissionIndex]=argument1 
    
    } else {
    
        if global.MissionBadges[global.CurrentMissionIndex]="" {
               TextToAdd=argument1
        } else {    
               TextToAdd=", " + argument1
        }
        global.MissionBadges[global.CurrentMissionIndex]=global.MissionBadges[global.CurrentMissionIndex]+TextToAdd
    
    }
    
}



