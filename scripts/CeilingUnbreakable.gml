Window=argument0
if abs(oPlayer.vspeed)<global.CeilingBreakSpeed {
    instance_create(x,y,Window)
    instance_destroy()
}
