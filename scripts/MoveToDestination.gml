if DestinationY=Floor {

        if DestinationType="Sound" { 
            //Arrived=place_meeting(x,y,oSuspiciousSound)
            //if Arrived=false {
                Arrived=abs(x-DestinationX)<2 //If we weren't heading ot a sound or can't quite reach it, fuck it.
            //}
        } else if DestinationType="Light Switch" { 
            Arrived=(place_meeting(x,y,oLightSwitch))
        } else if DestinationType="Position" { 
            Arrived=abs(x-DestinationX)<2 
        } else {
            Arrived=true
        }
  
        if Arrived {
            //Stop if we're there
            hspeed=0
            if DestinationType="Sound" { 
                //State="Panic"
                //PanicCount=3
                //alarm[2]=30 
                FinalDestination=noone
                Panic() //Distinguish if it was a sound or the player, here?
            }
            if DestinationX > x { image_xscale=1 } else { image_xscale=-1 }
            
            if DestinationType="Sound" { 
                  
                if instance_exists(oSuspiciousSound) { //If it really was a sound
                    with instance_nearest(x,y,oSuspiciousSound) { instance_destroy() } 
                    SoundHeard="No"
                }
                alarm[4]=250 //start patrolling then
                
            }
            
            //No code for if it's a light switch we've hit - the collisison will do that
            
            DestinationType="None"

        } else {
            //Stop if we have to
            if place_meeting(x+hspeed,y,oSolid) or !place_meeting(x+hspeed+(abs(bbox_left-bbox_right)),y+1,oSolid) {

                hspeed=0
                //State="Panic" // Could panic here if we want to.
                //PanicCount=3
                //alarm[2]=30 
                State="Guarding"
                alarm[4]=CalmDownTime
                SoundHeard="No"
                

            } else {
            //Move closer if we can
                hspeed=(DestinationX-x)/5
                if hspeed > Speed { hspeed= Speed }
                if hspeed < -Speed { hspeed=-Speed }
                if hspeed > 0 { image_xscale=1 } else if hspeed < 0 { image_xscale=-1 }

            }

        }

} else {

       Oriented=false
       hspeed=(StairsX-x)/5
       if hspeed > Speed { hspeed= Speed }
       if hspeed < -Speed { hspeed=-Speed }
       if hspeed=0 { x=StairsX }
       if hspeed > 0 { image_xscale=1 } else if hspeed < 0 { image_xscale=-1 }

}

