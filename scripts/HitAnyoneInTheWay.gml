BashTarget=instance_place(x,y,oGunman)
HitPlayer=instance_place(x,y,oPlayer)

if instance_exists(BashTarget) {

        if BashTarget.Type="Enforcer" {
            
            sound_play(aPunch4)
   
            
            BashTarget.DesiredSpeed=0
            Leftness=(sprite_index=OpenLeftSprite)
            if Leftness { BashTarget.hspeed=-5 } else { BashTarget.hspeed=5 }
            if (!Leftness && BashTarget.image_xscale=1) or (Leftness && BashTarget.image_xscale=-1) { //You're facing the way I'm going - I've hit you in the back
                BashTarget.sprite_index=sEnforcerStaggerForward
            } else {
                BashTarget.sprite_index=sEnforcerStaggerBack
            }
            BashTarget.image_speed=0.4
            BashTarget.State="Stagger"
            BashTarget.Mobility=false
            
        } else {
        
            sound_play(aDoorBash)
            
            Achieve("Doorbash")
        
            BashTargetProne=instance_create(BashTarget.x,BashTarget.y,BashTarget.ProneObject)  
            BashTargetProne.sprite_index=BashTarget.ProneSprite
            
            if sprite_index!=OpenLeftSprite { 
                BashTargetProne.image_xscale=-1
            }
        
            if BashTarget.Type="Gessler" {
                oGesslerController.DealtWith=true
                Achieve("GesslerDoorbash")
            }
            
            oRatings.Violence=oRatings.Violence+oRatings.KnockoutViolence
            
            with BashTarget { instance_destroy() }

        }
        
} 

if instance_exists(HitPlayer) && global.Dead=false {

    Achieve("DoorbashSelf")
    oPlayer.sprite_index=sPlayerLandHard
    if sprite_index=OpenLeftSprite {
        oPlayer.x=bbox_left-15
    } else {
        oPlayer.x=bbox_right+15    
    }
    if Contact!="Down" {
        oPlayer.y=oPlayer.y+(bbox_bottom-oPlayer.bbox_bottom)
    }
    Contact="Unconscious"
    oPlayer.image_speed=0
    oPlayer.speed=0
    oPlayer.gravity=0
    /*
    if instance_exists(oGesslerController) {
        oGesslerController.NearDoor=self.id
    }
    */
    alarm[1]=120
    sound_play(aDoorBash)
    
}

if !instance_exists(BashTarget) && !instance_exists(HitPlayer) {
    if Open=false { //closing
        sound_play(aDoorClose)
    } else {
        sound_play(aDoorOpen)
    }
}
