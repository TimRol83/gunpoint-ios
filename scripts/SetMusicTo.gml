if !variable_global_exists("CurMusic") { global.CurMusic = noone; }
if global.CurMusic != argument0 {
    if global.CurMusic != noone { sound_stop(global.CurMusic); }
    global.CurMusic = argument0;
    if argument0 != noone {
        sound_volume(argument0, 1);
        sound_loop(argument0);
    }
}
