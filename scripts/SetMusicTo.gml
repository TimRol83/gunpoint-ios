if !variable_global_exists("CurMusic") { global.CurMusic = noone; global.CurMusicSnd = -1; }
if global.CurMusic != argument0 {
    if global.CurMusicSnd != -1 { sound_stop(global.CurMusicSnd); sound_delete(global.CurMusicSnd); global.CurMusicSnd = -1; }
    global.CurMusic = argument0;
    if argument0 != noone {
        var fn; fn = string_delete(audio_get_name(argument0), 1, 1) + ".ogg";
        if file_exists(fn) {
            global.CurMusicSnd = sound_add(fn, 1, true);
            sound_volume(global.CurMusicSnd, 1);
            sound_loop(global.CurMusicSnd);
        }
    }
}
