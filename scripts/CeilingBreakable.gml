Window=argument0
if abs(oPlayer.vspeed)>=global.CeilingBreakSpeed or instance_exists(oPlayerThrown) {
    instance_create(x,y,Window)
    instance_destroy()
}
