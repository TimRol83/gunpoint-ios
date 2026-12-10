
if global.SmashNoise=aGlassSmash { global.SmashNoise=aGlassSmash2 } else { global.SmashNoise=aGlassSmash } 

if global.Hushcracker=true && oPlayer.sprite_index=sPlayerHushcracker {
    if global.Power>=global.HushcrackerCost {
        sound_play(aGlassSmashQuiet)
        global.Power=global.Power-global.HushcrackerCost 
    } else {
        ImportantTutorial("The Hushcracker needs " + string(round(100*(global.HushcrackerCost/global.PowerMax))) + "% of your gadget charge.",60,2)

        instance_create(x,y+35,oSuspiciousSound)
        instance_create(x,y-35,oSuspiciousSound)
        sound_play(global.SmashNoise)
    }
} else {
    instance_create(x,y+35,oSuspiciousSound)
    instance_create(x,y-35,oSuspiciousSound)
    sound_play(global.SmashNoise)
}

i=5+random(5)
do {
   Frag=instance_create(bbox_left+i,y,oFragment) 
   Frag.vspeed=(1+random(1))*oPlayer.vspeed/global.BreakSpeed //1 if he was only just quick enough to break it
   i=i+5+random(5)
} until i>sprite_width

oPlayer.vspeed=oPlayer.vspeed*0.6



instance_destroy()
