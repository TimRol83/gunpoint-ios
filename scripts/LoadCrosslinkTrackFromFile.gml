FileName=argument0
LoopVolume=argument1
LoopGroup=argument2 //We'll use 3 for crosslink layers

global.CrosslinkMusic=FMODSoundAdd(FileName,0,0)
if global.CrosslinkMusic!=0 {
    FMODSoundSetGroup(global.CrosslinkMusic,LoopGroup)
    FMODSoundSetMaxVolume(global.CrosslinkMusic,LoopVolume)
    global.CrosslinkInstance=FMODSoundLoop(global.CrosslinkMusic,1)
}
