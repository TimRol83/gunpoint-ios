if (variable_global_exists("CurMusic")) {
    if (global.CurMusic != noone) {
        sound_stop(global.CurMusic);
        global.CurMusic = noone;
    }
}
