//This is triggered when oLoops.alarm[1] counts down. It's where we load music, so it's laso where we should check the stored file for if the right music is playing

if MusicMatchesFile() { exit } //Hurray, no need to do anything!

//We've got to change music, so unload everything first.
UnloadAllLoops()

global.MusicToUnload=global.MusicInstance
global.CrosslinkMusicToUnload=global.CrosslinkInstance

global.CrosslinkMusic=noone
global.CrosslinkInstance=noone            
global.MusicInstance=noone
global.CurrentMusic=noone            

if oLoops.Music=mLeviathan {
            LoadTrackFromFile(working_directory + "\Music\Leviathan.ogg",global.MusicVolume,1)
            LoadCrosslinkTrackFromFile(working_directory + "\Music\LeviathanCrosslink.ogg",global.MusicVolume,3)
} else if oLoops.Music=mColdHalls {
            LoadTrackFromFile(working_directory + "\Music\ColdHalls.ogg",global.MusicVolume,1)
            LoadCrosslinkTrackFromFile(working_directory + "\Music\ColdHallsCrosslink.ogg",global.MusicVolume,3)
} else if oLoops.Music=mShop {
            LoadTrackFromFile(working_directory + "\Music\Shop.ogg",global.MusicVolume,1)
}

