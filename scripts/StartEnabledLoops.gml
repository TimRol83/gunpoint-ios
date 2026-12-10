Reboot=false
oInventory.BlackOut=false

sound_stop(aRain)
sound_stop(aRainIndoors)
sound_stop(aVibrate)

RainOutdoors=false //Don't think either are playing, or we'll never fade the right one in
RainIndoors=false
PlayerSpotted=false
NormalMusic=false
CrosslinkMusic=false

if Raining=true { Rain() } //Doesn't need to check if already playing, restarting offers no interruption

if MusicMatchesFile() { 
    exit 
} //Hurray, no need to do anything!

//We've got to change music, so unload everything first.
UnloadAllLoops()

if oLoops.Music=mLeviathan {
            LoadTrackFromFile(working_directory + "\Music\Leviathan.guns",global.MusicVolume,1)
            LoadCrosslinkTrackFromFile(working_directory + "\Music\LeviathanCrosslink.guns",global.MusicVolume,3)
} else if oLoops.Music=mLeviathanLowKey {
            LoadTrackFromFile(working_directory + "\Music\LeviathanLowKey.guns",global.MusicVolume,1)
            LoadCrosslinkTrackFromFile(working_directory + "\Music\LeviathanLowKeyCrosslink.guns",global.MusicVolume,3)
} else if oLoops.Music=mColdHalls {
            LoadTrackFromFile(working_directory + "\Music\ColdHalls.guns",global.MusicVolume,1)
            LoadCrosslinkTrackFromFile(working_directory + "\Music\ColdHallsCrosslink.guns",global.MusicVolume,3)
} else if oLoops.Music=mSubterfuge {
            LoadTrackFromFile(working_directory + "\Music\SubterfugeShuffle.guns",global.MusicVolume,1)
            LoadCrosslinkTrackFromFile(working_directory + "\Music\SubterfugeShuffleCrosslink.guns",global.MusicVolume,3)
} else if oLoops.Music=mTheme {
            LoadTrackFromFile(working_directory + "\Music\Theme.guns",global.MusicVolume,1)
            global.CrosslinkInstance=noone
} else if oLoops.Music=mFiveFloorGoodbye {
            LoadTrackFromFile(working_directory + "\Music\FiveFloorGoodbye.guns",global.MusicVolume,1)
            global.CrosslinkInstance=noone
} else if oLoops.Music=mSecurity {
            LoadTrackFromFile(working_directory + "\Music\Security.guns",global.MusicVolume,1)
            LoadCrosslinkTrackFromFile(working_directory + "\Music\SecurityCrosslink.guns",global.MusicVolume,3)
} else if oLoops.Music=mShop {
            LoadTrackFromFile(working_directory + "\Music\Shop.guns",global.MusicVolume,1)
            FMODInstanceSetPosition(global.MusicInstance,random(0.6))
            global.CrosslinkInstance=noone
            FMODGroupSetVolume(1,0)
            FadeLoopIn(1,2)
}

SetMusicFile() //Logs the track index and the instance IDs

if global.MusicInstance>0 { FMODInstanceSetPaused(global.MusicInstance,0) }
if global.CrosslinkInstance>0 { FMODInstanceSetPaused(global.CrosslinkInstance,0) }

