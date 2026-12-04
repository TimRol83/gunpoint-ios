//Draw the rating
draw_set_font(global.fRatings)
draw_text(BarX+BarWidth+20,argument0,argument1)
draw_set_font(global.fTutorial)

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



