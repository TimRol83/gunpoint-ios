var _raw = string(argument0), _vol = argument1, _base = _raw;
while (string_pos("\\", _base) > 0) _base = string_delete(_base, 1, string_pos("\\", _base));
while (string_pos("/", _base) > 0) _base = string_delete(_base, 1, string_pos("/", _base));
_base = string_replace(_base, ".guns", ".ogg");
if (variable_global_exists("iOSCrossInst") && global.iOSCrossInst != -1) {
    audio_stop_sound(global.iOSCrossInst);
    if (variable_global_exists("iOSCrossStream") && global.iOSCrossStream != -1) audio_destroy_stream(global.iOSCrossStream);
    global.iOSCrossInst = -1; global.iOSCrossStream = -1;
}
if (file_exists(_base)) {
    global.iOSCrossStream = audio_create_stream(_base);
    global.iOSCrossInst = audio_play_sound(global.iOSCrossStream, 10, true);
    audio_sound_gain(global.iOSCrossInst, _vol, 0);
}
