if oInventory.Selection!=1 { 
    oInventory.Selection=1
    SwitchToGloves()
}


if (Contact="Down" or Contact="Up" or Contact="Left" or Contact="Right" or Contact="Pinned") and MouseControls=true and hspeed=0 and gravity=0 { //If we're free to jump
    DesiredSpeed=0
    vspeed=0
    alarm[4]=JumpChargeTime/TimeFactor //Time until fully charged
    sound_stop(aBullfrogCharge)
    sound_play(aBullfrogCharge)
    alarm[5]=1 //Show dots
    WaitingToCharge=false
    oInventory.x=oPlayer.x
    oInventory.y=oPlayer.y
    JumpDragMax=point_distance(x,y,mouse_x,mouse_y) //Set the max jump distance to current cursor distance
} else { //Keep trying
    WaitingToCharge=true
    exit
}

JumpSoundPlayed=false

if Contact="Down" && sprite_index!=sPlayerCrouch {

    if mouse_x < x { 
        Facing=-1 
        PreserveRight()
    } else { 
        Facing=1 
        PreserveLeft()
    }
    
    PreserveBottom()
    sprite_index=sPlayerCrouch
    image_index=0
    image_speed=TimeFactor*image_number/JumpChargeTime
    if JumpChargeTime=0.01 { 
        image_speed=0
        image_index=image_number-1
    }
    RestoreBottom()
    
    if mouse_x < x { 
        Facing=-1 
        RestoreRight()
        NearestFreeSpotHorizontal()
    } else { 
        Facing=1 
        RestoreLeft()
        NearestFreeSpotHorizontal()
    }

}

KeyControls=false

