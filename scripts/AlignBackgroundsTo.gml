

//Establish camera norm
GroundLevel=argument0
if GroundLevel+(view_hview/2)>room_height {
    NormalCamera=room_height-view_hview
} else if GroundLevel-(view_hview/2)>room_height {
    NormalCamera=0
} else {
    NormalCamera=GroundLevel-(view_hview/2)
}
view_yview=NormalCamera
//sound_stop_all()

AlignBackgroundCoordinates()

    background_visible[0]=true
    background_visible[1]=true
    background_visible[2]=true
    background_visible[3]=true
    
    background_visible[4]=false
    background_visible[5]=false
    background_visible[6]=false
    background_visible[7]=false
    
