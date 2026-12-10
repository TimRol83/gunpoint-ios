
if object_index=oWindowBreakable or object_index=oWindow {SoundOffset=-5} else {SoundOffset=5}

if global.SmashNoise=aGlassSmash { global.SmashNoise=aGlassSmash2 } else { global.SmashNoise=aGlassSmash } 


if argument0.sprite_index=sPlayerHushcracker {
    if global.Power>=global.HushcrackerCost {
        sound_play(aGlassSmashQuiet)
        global.Power=global.Power-global.HushcrackerCost 
        Achieve("Hushcracker")
    } else {
        ImportantTutorial("The Hushcracker needs " + string(round(100*(global.HushcrackerCost/global.PowerMax))) + "% of your gadget charge.",60,2)
        instance_create(x+(SoundOffset*3),bbox_bottom-4,oSuspiciousSound)
        sound_play(global.SmashNoise)
    }
} else {
    instance_create(x+(SoundOffset*3),bbox_bottom-4,oSuspiciousSound)
    sound_play(global.SmashNoise)
}

i=10+random(5)
do {
   Frag=instance_create(x,bbox_top+i,oFragment) 
   Frag.hspeed=(1+random(1))*argument0.hspeed/global.BreakSpeed //1 if he was only just quick enough to break it
   i=i+5+random(5)
} until i>sprite_height

//if Contact!="Tackled" {
if Contact="None" { //Only if in mid-air
    argument0.hspeed=argument0.hspeed*0.6
    if argument0=oPlayer { 
        oPlayer.sprite_index=sPlayerSmash 
    }  
}

instance_destroy()
