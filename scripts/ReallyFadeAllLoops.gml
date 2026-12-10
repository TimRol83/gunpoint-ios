exit
if !instance_exists(oLoops) {exit}
FadeTime=argument0

oLoops.alarm[1]=room_speed*FadeTime //Play oLoops.Music then //Which means StartEnabledLoops()

FadeLoopOut(0,FadeTime)
