if global.Dead { exit }
HesInFrontOfUs = ((image_xscale=1 && oPlayer.x > x) or (image_xscale=-1 && x > oPlayer.x))
HesVisible = Type="Pro" or (oPlayer.LightLevel > 0 or point_distance(x,y,oPlayer.x,oPlayer.y) < 50) //50 is the 'sight in the dark' range
ClearLineOfSight = !collision_line(x,y,oPlayer.x,oPlayer.y,oBlock,false,true)
if  alarm[7] < 1 { Scared=false } //We haven't been at Gunpoint for a short while
PlayerDistance=oPlayer.x-x

if Type="Sniper" {
    //Snipers see everything in the direction they're facing
    HesInViewingRange = true
} else {
    HesInViewingRange = (abs(x-oPlayer.x) > abs(y-oPlayer.y)) && (abs(x-oPlayer.x)<Range) //Right angle, within range
}

if Type!="Pro" && Type!="Sniper" {
    //Only non-pros care if someone's in their way
    ClearLineOfSight=ClearLineOfSight && !collision_line(x,y,oPlayer.x,oPlayer.y,oGunman,false,true) 
}

if ClearLineOfSight=true {
    ClearLineOfSight=ClearLineOfSight && !collision_line(x,y,oPlayer.x,oPlayer.y,oDoorGatecrash,false,true) 
}

    
//If the player's in the direction we're looking
if HesInFrontOfUs { 

    //If we have a clear line of sight to him
    if ClearLineOfSight {
    
        if State="Eyes on hostile" or HesInViewingRange { //If we could see him last frame OR he's in our normal viewing angle
        
            if Type!="Pro" && Type!="Sniper" && HesVisible {
            //Pros and snipers don't care if they're at gunpoint, everyone else does
                if Gunpoint=true { 
                    if abs(PlayerDistance)<60 {
                        x=x-0.7*PlayerDistance/abs(PlayerDistance)
                
                        if hspeed<0 {
                           Distance=room_width-x
                        } else {
                            Distance=x
                        }
                
                        PreserveRight()
                        PreserveBottom()
                        sprite_index=WalkingSprite
                        RestoreRight()
                        RestoreBottom()
                
                        Frame=floor(Distance/WalkAnimationRate)
                        image_index=Frame-(floor(Frame/image_number)*image_number) 
                
                    }
            
                    if abs(PlayerDistance)>50 { //Player is far enough away, play it safe
                        Scared=true 
                    } else { //Player is too close, man up and fire!
                        Scared=false
                    }
                } 
            }
        
            if (Cocked="Cocked" or Type="Sniper") && HesVisible { //We only check visibility if we need to be sure enough to fire. Snipers don't have to cock.
                     
                if Type="Gessler" {
                     if oGesslerController.HoldOffOnFiring=true && oPlayer.hspeed<1.6 { //Give the player a sec, if he hasn't come closer
                        Scared=true 
                     }
                }
                
                if Scared=false { PlayerShot(image_xscale) } //Call the function for shooting the player 
           
            } else { //If we're not cocked, we cock even if he's not clearly visible, since we sense movement

                if HesVisible {
                    State="Eyes on hostile"
                    if Witness=false {
                        Witness=true
                        oRatings.Witnesses=oRatings.Witnesses+1
                    }
                    if instance_exists(oLoops) {oLoops.PlayerSpotted=true}
                    hspeed=0
                } else {
                    if State="Moving" && DestinationType="Light Switch" { //If we're in the dark looking for a light switch
                        Speed=1 //Don't stop, but move carefully
                        hspeed=1
                    }
                } 
                
                //Maybe add a different state for if we're sensing the player but not seeing him, so we still move in the dark

                if Cocked="Uncocked" {
            
                    Cocked="Cocking"
                    sprite_index=ShootingSprite
                    image_index=0
                    image_speed=0
                    sound_play(aPistolLoad)
                    
                    alarm[1]=30 //Be ready to fire in half a second
                    if Type="Pro" { alarm[1]=15 }
                    

                }

            }
            
            //Either way, make a note that we're seeing him
            if HesInViewingRange && HesVisible { 
                State="Eyes on hostile"
                hspeed=0 //In case we were moving, stop
                DestinationX=oPlayer.x //We'll head to where he is now, but not until state=moving
                LastKnownY=oPlayer.y
                if oPlayer.StairClimb=true && Type!="Sniper"  { //If he went in some stairs, we'll randomly select which way to go. Might change this to always know hwere you go, to cover edge cases more easily
                    //not sure if this bit is actually doing anything anymore
                    if random(1)>0.5 { FloorOffset=-130 } else { FloorOffset=130 }
                    TryThisFloor=instance_place(x,Floor+FloorOffset,oSoundZone)
                    if instance_exists(TryThisFloor) { DestinationY=TryThisFloor.y }
                }
            }
            
        } //In front of us and clear shot, but out of viewing angle

    } else { //In front of us but line blocked

        if State="Eyes on hostile" && Type!="Gessler" && Type!="Sniper"  { //If we were seeing him (Gessler never moves)
            DestinationType="Sound" //Not really but the principle's the same
            State="Moving" //Move out!
            instance_create(DestinationX,LastKnownY,oPlayerLastKnown)
            if oPlayer.StairClimb=true {
                PlayerStairs=instance_nearest(oPlayer.x,oPlayer.y,oStairs)
                     
                if instance_exists(PlayerStairs.Upstairs) && random(2)<1 {
                    DestinationY=PlayerStairs.Upstairs.Floor
                } else if instance_exists(PlayerStairs.Downstairs) {
                    DestinationY=PlayerStairs.Downstairs.Floor
                }
                
                StairExitSprite=instance_nearest(PlayerStairs.x,PlayerStairs.y,oStairArrive)
                if instance_exists(StairExitSprite) {
                    if StairExitSprite.sprite_index=oPlayer.StairExit {
                        DestinationY=Floor
                        hspeed=0
                        State="Guarding"
                    }
                }
            }
                    
        } 
        
    }

} else { //We're not facing him

    if State="Eyes on hostile" { //Was I seeing him a second ago?

        if ClearLineOfSight && HesVisible { //He's jumped over us!

            if image_xscale=1 { image_xscale=-1 } else { image_xscale=1 } //Turn around! 
            
        } else if Type!="Sniper" { //He's gone.

           Panic()

        }
    }

}

if Gunpoint=true { alarm[7]=17 }
Gunpoint=false //If it was true, we assume it isn't anymore until the gun-pointing code tells us otherwise.

