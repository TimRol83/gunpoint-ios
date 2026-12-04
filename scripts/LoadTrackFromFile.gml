var _raw = string(argument0);
var _vol = argument1;
var _base = _raw;
while (string_pos("\\", _base) > 0) _base = string_delete(_base, 1, string_pos("\\", _base));
while (string_pos("/", _base) > 0) _base = string_delete(_base, 1, string_pos("/", _base));
_base = string_replace(_base, ".guns", ".ogg");
if (variable_global_exists("iOSMusicSnd") && global.iOSMusicSnd > 0) {
    sound_stop(global.iOSMusicSnd);
    sound_delete(global.iOSMusicSnd);
    global.iOSMusicSnd = 0;
}
if (file_exists(_base)) {
    global.iOSMusicSnd = sound_add(_base, 3, true);
    if (global.iOSMusicSnd > 0) {
        sound_volume(global.iOSMusicSnd, _vol);
        if (oLoops.Music == mTheme) sound_play(global.iOSMusicSnd);
        else sound_loop(global.iOSMusicSnd);
    }
}
