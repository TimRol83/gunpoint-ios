
    sprite_index=sPlayerPounceGunman
    Opponent.sprite_index=Opponent.ProneSprite
    Opponent.image_speed=0.5
    Opponent.image_index=1 //The punch impact moment
    Opponent.Mobility=false
    image_index=1 //The punch impact moment
    image_speed=0.5 //pretty quick animation for the pullback
    alarm[3]=6
    Opponent.PunchCount=Opponent.PunchCount+1
    if Opponent.Type="Gessler" {
        oGesslerController.OneLiner="Such a punchable face."
        Achieve("GesslerPunch")
        if Opponent.PunchCount=oRatings.PunchMax { Achieve("GesslerPunchDeath") }
        oGesslerController.DealtWith=true
    }
    if Opponent.PunchCount=oRatings.PunchMax { //totally dead
        Kill(Opponent)
    } else if Opponent.PunchCount<oRatings.PunchMax {
        Opponent.State="Unconscious"
    }
    sound_play(global.Punches[floor(random(3))])
    HeardByGuardsWithin(x,y,200)
    if instance_exists(oGuidanceGuards) { oGuidanceGuards.visible=false }


