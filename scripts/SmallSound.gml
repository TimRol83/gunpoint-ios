ThisSoundZone=collision_point(argument0,argument1,oSoundZone,true,false)//Make a note of which sound zone we're in
        if instance_exists(ThisSoundZone) {
            ThisSoundZone.SoundHeard="Tiny"
            ThisSoundZone.SoundX=x   
            ThisSoundZone.SoundY=y
        }
