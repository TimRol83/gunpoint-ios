if argument0>0 {
    if FMODInstanceIsPlaying(argument0) {
        SoundToFree=FMODInstanceGetSound(argument0)
        FMODInstanceStop(argument0)
        FMODSoundFree(SoundToFree)
    }
}


