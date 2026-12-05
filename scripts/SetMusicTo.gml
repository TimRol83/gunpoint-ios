var _trk = argument0;
if (_trk == noone && instance_exists(oPlayer)) _trk = mSubterfuge;
if (instance_exists(oLoops)) {
    if (oLoops.Music != _trk) {
        if (oLoops.Music != noone) sound_stop(oLoops.Music);
        oLoops.Music1 = _trk;
        oLoops.Music = _trk;
        if (_trk != noone) sound_volume(_trk, 1); sound_loop(_trk);
    }
    oLoops.Reset = true;
    oInventory.BlackOut = true;
} else if (_trk != noone) {
    sound_volume(_trk, 1); sound_loop(_trk);
}
