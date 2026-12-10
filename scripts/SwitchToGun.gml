
if hspeed=DesiredSpeed && oPlayer.HasGun=true && oInventory.Selection!=3 && Contact="Down" && MouseControls=true && !mouse_check_button(mb_left) && global.Dead=false { //We only just switched and we're not skidding
    oInventory.Selection=3
    oInventory.OldSelection=3
    MaxSpeed=1.5
    sound_play(aPistolLoad)
        PreserveBottom()
        sprite_index=sPlayerArmless
        RestoreBottom()
        image_index=0
        image_speed=0.3
        KeyControls=true 
        MouseControls=true
    
}

