SpeedLimit=argument0 // It'll be positive if we're going right, negative otherwise

if SpeedLimit<0 { //It's negative, we're going left

    if hspeed-Acceleration>SpeedLimit { //We're not at max (negative) speed
        if hspeed>0 {hspeed=hspeed-Deceleration} else {hspeed=hspeed-Acceleration} //A variable each moving object should set for itself
    } else { //We're about to hit or have already gone over the speed limit
        hspeed=SpeedLimit
    }
    
} else if SpeedLimit>0 { //We're going right

    if hspeed+Acceleration<SpeedLimit { //We're not at max speed
        if hspeed<0 {hspeed=hspeed+Deceleration} else {hspeed=hspeed+Acceleration} //A variable each moving object should set for itself
    } else { //We're about to hit or have already gone over the speed limit
        hspeed=SpeedLimit
    }

} else { //SpeedLimit is zero, we're trying to stop

    if hspeed<0 {
        if hspeed+Deceleration<0 { //If we still need to decelerate
            hspeed=hspeed+Deceleration
        } else {
            hspeed=0
        }
    } else {
        if hspeed-Deceleration>0 { //If we still need to decelerate
            hspeed=hspeed-Deceleration
        } else {
            hspeed=0
        }
    }
}

    
