if (argument0 == 1 && variable_global_exists("iOSMusicInst") && global.iOSMusicInst != -1) audio_sound_gain(global.iOSMusicInst, argument1, 0);
if (argument0 == 3 && variable_global_exists("iOSCrossInst") && global.iOSCrossInst != -1) audio_sound_gain(global.iOSCrossInst, argument1, 0);
return 0;
