/* Dunno why this doesn't work but it was there to prevent a problem that's never come up, so, well.
if oLoops.alarm[2]>0 { //Something's already fading
//    FMODGroupSetVolume(oLoops.FadeOutGroup,0) //Silence it first
}
*/

oLoops.FadeOutGroup=argument0
oLoops.FadeOutTime=argument1

oLoops.alarm[2]=oLoops.FadeOutTime*room_speed

