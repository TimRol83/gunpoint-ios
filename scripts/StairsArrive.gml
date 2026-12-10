if global.Dead=false {
    oPlayer.visible=true
    KeyControls=true
    MouseControls=true
    oPlayer.StairClimb=false
    with oPlayer { move_contact_solid(270,10) }
}
