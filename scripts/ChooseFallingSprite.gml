if sprite_index=sPlayerSmash or sprite_index=sPlayerHushcracker { exit }

if hspeed>0 {
    Facing=1
} else if hspeed<0 {
    Facing=-1
}

if Contact="Up" or SecondContact="Up" {
    PreserveBottom()
} else if Contact="Down" or SecondContact="Down" {
    PreserveTop()
}

if vspeed=0 { hFactor=100 } else { hFactor=abs(hspeed/vspeed) }

if vspeed>0 { //Going down
    if sprite_index=sPlayerJumpUp { sprite_index=sPlayerFall } else
    if sprite_index=sPlayerDiagonalUp { sprite_index=sPlayerDiagonalDown } else {
        
        if sprite_index!=sPlayerDiagonalDown && sprite_index!=sPlayerFall { //Choose between diagonal down, fall or leap
        
            if hFactor<FallFactor { sprite_index=sPlayerFall } else
            if hFactor<LeapFactor { sprite_index=sPlayerDiagonalDown } else
            if abs(hspeed)>LeapLimit { sprite_index=sPlayerLeap } else { 
            
                sprite_index=sPlayerFall 
            }
        }
        
    }
} else if vspeed<0 { //Going up - assume we're not coming from a 'falling down' pose
   
     if sprite_index!=sPlayerJumpUp && sprite_index!=sPlayerDiagonalUp { //If we're already 'flying', don't change around too much
        if hFactor<FallFactor { sprite_index=sPlayerJumpUp } else
        if hFactor<LeapFactor { sprite_index=sPlayerDiagonalUp } else
        if abs(hspeed)>LeapLimit { sprite_index=sPlayerLeap } else { sprite_index=sPlayerJumpUp }
    }
    
}

if Contact="Up" or SecondContact="Up" {
    RestoreBottom()
} else if Contact="Down" or SecondContact="Down" {
    RestoreTop()
}


NearestFreeSpotHorizontal()

