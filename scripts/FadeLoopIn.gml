/* Dunno why this doesn't work but it was there to prevent a problem that's never come up, so, well.
if oLoops.alarm[3]>0 { //Something's already fading
//    FMODGroupSetVolume(oLoops.FadeInGroup,global.MusicVolume) //Jam it up to full first
}
*/
oLoops.FadeInGroup=argument0
oLoops.FadeInTime=argument1

oLoops.alarm[3]=oLoops.FadeInTime*room_speed

