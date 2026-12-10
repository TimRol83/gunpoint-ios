sprite_index=sPlayerLandHard
                    sound_play(aPunch4)
                    image_speed=LandingHardAnimationSpeed
                    image_index=0
                    HeardByGuardsWithin(oPlayer.x,oPlayer.y,200)
                    alarm[9]=image_number/LandingHardAnimationSpeed //Give controls back then
                    KeyControls=false
                    MouseControls=false
                    Contact="Picking Self Up"
                    hspeed=0;SpeedChangeDebug="Collision 1"

