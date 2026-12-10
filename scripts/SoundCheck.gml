if Type="Gessler" or Type="Sniper" {exit}
    if SoundHeard="Suspicious React" {
    
        SoundHeard="No"
        State="Moving"

    } else {

        if State!="Moving" {

            if SoundHeard="Small React" {

                if ThisSoundZoneSoundX > x { image_xscale=1 } else { image_xscale=-1 } //Turn to face it
                SoundHeard="No"
                ThisSoundZone=instance_nearest(x,y,oSoundZone)//Make a note of which sound zone we're in
                if instance_exists(ThisSoundZone) { ThisSoundZone.SoundHeard="No" }
  
            }

        }

    }
    
    if SoundHeard="Small" { 
        alarm[3] = 20
        SoundHeard = "Small Reacting"
    } else if SoundHeard="Suspicious" { 
        alarm[3] = 20
        SoundHeard = "Suspicious Reacting"
    }

