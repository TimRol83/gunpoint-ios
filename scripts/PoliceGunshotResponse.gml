
    if oTutorial.alarm[1]=-1 {
        if !instance_exists(oSniper) {
            oTutorial.alarm[1]=(oRatings.TimeBest/2)*room_speed
        }
    }
