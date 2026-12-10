
Gunlinked=false

if instance_exists(MyGun) && Type!="Sniper" {

    if MyGun.LinkTarget!=noone and MyGun.LinkTarget!=MyGun.NullTarget {
        Gunlinked=true
    }

}

if Gunlinked=false {

    sprite_index=ShootingSprite
    image_index=1
    image_speed=0.2

    sound_play(aPistolShot) //Fire the gun regardless of whether we're going to hit

    ShotGlass=collision_line(x,y,oPlayer.x,oPlayer.y,oGlassSolid,true,true) //Did we hit a goddamn window?
    while instance_exists(ShotGlass) {
        with ShotGlass { GlassBrokenBy(self.id) }
        ShotGlass=collision_line(x,y,oPlayer.x,oPlayer.y,oGlassSolid,true,true) //Did we hit a goddamn window?
    }

    TrackingSpeed=abs(oPlayer.vspeed*5)
    Proximity=((Range/2)-abs(x-oPlayer.x))/(Range/20) //10 if point blank
    if Proximity<0 {Proximity=0}
    if (random(100) < Accuracy - TrackingSpeed + Proximity) && (random(100) > global.Deathfluke*20) { //Chance we'll hit
        KillPlayer()
        alarm[0]=180 //Don't do anything else for a while.
        if Contact="Down" {
            if (x<oPlayer.x && oPlayer.Facing=1) or (x>oPlayer.x && oPlayer.Facing=-1) { //I shot him from the left and he's facing right, or I shot him from the right and he's facing left.
                PreserveBottom()
                oPlayerShot.sprite_index=sPlayerShotBehind
                RestoreBottom()
            } else { //I must have shot him from the front
                PreserveBottom()
                oPlayerShot.sprite_index=sPlayerShotFront
                RestoreBottom()
            }
            oPlayerShot.image_xscale=oPlayer.Facing
            oPlayerShot.image_speed=0.5
            oPlayerShot.hspeed=0
            oPlayerShot.vspeed=0
            oPlayerShot.gravity=0
        } else {
            oPlayerShot.gravity=theGravity
            oPlayerShot.image_xscale=image_xscale*-1
            oPlayerShot.image_speed=0
            oPlayerShot.hspeed=oPlayerShot.hspeed+image_xscale
        }

        if Contact="Pinned" && instance_exists(Opponent) { //If someone else was pinned and I've just shot the guy off them, tell them to get up.
            Opponent.visible=1
            Opponent.State = "Panic"
            Opponent.alarm[2]=150
            Opponent.alarm[1]=60
        }

    } else {
        alarm[0]=60 //Missed! Delay before firing again
        Accuracy=Accuracy+5 //Try not to miss a whole bunch of times in a row
    }

} else {
     
    if Type="Gessler" { Achieve("GesslerDryFire") }
     MyGun.Activate=true  

}

