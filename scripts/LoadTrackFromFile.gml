FileName=argument0
LoopVolume=argument1
LoopGroup=argument2

global.CurrentMusic=FMODSoundAdd(FileName,0,0)
if global.CurrentMusic!=0 {
    FMODSoundSetGroup(global.CurrentMusic,LoopGroup)
    FMODSoundSetMaxVolume(global.CurrentMusic,LoopVolume)
    if oLoops.Music=mTheme {
        global.MusicInstance=FMODSoundPlay(global.CurrentMusic,1)
    } else {
        global.MusicInstance=FMODSoundLoop(global.CurrentMusic,1)
    }

}
