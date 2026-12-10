if place_meeting(x,NewY,oSolid) or 
place_meeting(NewX,NewY,oSolid) or 
place_meeting(x,NewY,oGlass) or 
place_meeting(NewX,NewY,oGlass) {
    return true
} else {
    return false
}
