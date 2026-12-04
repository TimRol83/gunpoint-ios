var _raw = string(argument0), _vol = argument1, _base = _raw;
while (string_pos("\\", _base) > 0) _base = string_delete(_base, 1, string_pos("\\", _base));
while (string_pos("/", _base) > 0) _base = string_delete(_base, 1, string_pos("/", _base));
_base = string_replace(_base, ".guns", ".ogg");
if (variable_global_exists("iOSMusicInst") && global.iOSMusicInst != -1) { sound_stop(global.iOSMusicInst); global.iOSMusicInst = -1; }
var _snd = -1;
if (_base == "ColdHalls.ogg") _snd = snd_ColdHalls;
if (_base == "ColdHallsCrosslink.ogg") _snd = snd_ColdHallsCrosslink;
if (_base == "FiveFloorGoodbye.ogg") _snd = snd_FiveFloorGoodbye;
if (_base == "FiveFloorGoodbyeCrosslink.ogg") _snd = snd_FiveFloorGoodbyeCrosslink;
if (_base == "Leviathan.ogg") _snd = snd_Leviathan;
if (_base == "LeviathanCrosslink.ogg") _snd = snd_LeviathanCrosslink;
if (_base == "LeviathanLowKey.ogg") _snd = snd_LeviathanLowKey;
if (_base == "LeviathanLowKeyCrosslink.ogg") _snd = snd_LeviathanLowKeyCrosslink;
if (_base == "Security.ogg") _snd = snd_Security;
if (_base == "SecurityCrosslink.ogg") _snd = snd_SecurityCrosslink;
if (_base == "Shop.ogg") _snd = snd_Shop;
if (_base == "SubterfugeShuffle.ogg") _snd = snd_SubterfugeShuffle;
if (_base == "SubterfugeShuffleCrosslink.ogg") _snd = snd_SubterfugeShuffleCrosslink;
if (_base == "Theme.ogg") _snd = snd_Theme;
if (_snd != -1) {
    global.iOSMusicInst = _snd;
    sound_volume(_snd, _vol);
    if (oLoops.Music == mTheme) sound_play(_snd); else sound_loop(_snd);
}
