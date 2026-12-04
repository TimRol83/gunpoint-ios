var _raw = string(argument0);
var _vol = argument1;
var _base = _raw;
while (string_pos("\\", _base) > 0) _base = string_delete(_base, 1, string_pos("\\", _base));
while (string_pos("/", _base) > 0) _base = string_delete(_base, 1, string_pos("/", _base));
_base = string_replace(_base, ".guns", ".ogg");
if (variable_global_exists("iOSMusicInst") && global.iOSMusicInst != -1) {
    audio_stop_sound(global.iOSMusicInst);
    global.iOSMusicInst = -1;
}
if (variable_global_exists("iOSMusicStream") && global.iOSMusicStream != -1) {
    audio_destroy_stream(global.iOSMusicStream);
    global.iOSMusicStream = -1;
}
if (!file_exists(_base) && file_exists(working_directory + _base)) _base = working_directory + _base;
if (file_exists(_base)) {
    global.iOSMusicStream = audio_create_stream(_base);
    if (global.iOSMusicStream != -1) {
        global.iOSMusicInst = audio_play_sound(global.iOSMusicStream, 10, (oLoops.Music != mTheme));
        audio_sound_gain(global.iOSMusicInst, _vol, 0);
    }
}
