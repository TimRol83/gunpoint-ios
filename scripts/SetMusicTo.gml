if (instance_exists(oLoops)) {
    if (oLoops.Music != argument0) {
        if (oLoops.Music != noone) sound_stop(oLoops.Music);
        oLoops.Music1 = argument0;
        oLoops.Music = argument0;
        if (argument0 != noone) sound_loop(argument0);
    }
    oLoops.Reset = true;
    oInventory.BlackOut = true;
} else if (argument0 != noone) {
    sound_loop(argument0);
}
