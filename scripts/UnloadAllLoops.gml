if (variable_global_exists("iOSMusicInst") && global.iOSMusicInst != -1) { audio_stop_sound(global.iOSMusicInst); global.iOSMusicInst = -1; }
if (variable_global_exists("iOSMusicStream") && global.iOSMusicStream != -1) { audio_destroy_stream(global.iOSMusicStream); global.iOSMusicStream = -1; }
if (variable_global_exists("iOSCrossInst") && global.iOSCrossInst != -1) { audio_stop_sound(global.iOSCrossInst); global.iOSCrossInst = -1; }
if (variable_global_exists("iOSCrossStream") && global.iOSCrossStream != -1) { audio_destroy_stream(global.iOSCrossStream); global.iOSCrossStream = -1; }
