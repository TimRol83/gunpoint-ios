if instance_exists(oLoops) {
    if oLoops.Music != argument0 {
        if oLoops.Music != noone { sound_stop(oLoops.Music); }
        oLoops.Music = argument0;
        if argument0 != noone {
            sound_volume(argument0, 1);
            sound_loop(argument0);
        }
    }
}