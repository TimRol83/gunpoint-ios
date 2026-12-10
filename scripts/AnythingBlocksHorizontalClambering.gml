var ClamberCollide;
ClamberCollide=false
if place_meeting(NewX,y,oSolid) or 
place_meeting(NewX,NewY,oSolid) or 
place_meeting(NewX,y,oGlass) or 
place_meeting(NewX,NewY,oGlass) {
    ClamberCollide=true
}

if abs(x-NewX)>abs(bbox_right-bbox_left)+1 { //Gap between the spots we checked
    if place_meeting(x+(bbox_right-bbox_left),y,oSolid) or place_meeting(x+(bbox_right-bbox_left),y,oGlass) {
        ClamberCollide=true
    }
}

return ClamberCollide


