Window=argument0
if abs(oPlayer.hspeed)>=global.BreakSpeed {
    instance_create(x,y,Window)
    instance_destroy()
}
