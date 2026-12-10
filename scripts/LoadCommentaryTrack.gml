FileName=argument0

global.Commentary=FMODSoundAdd(FileName,0,0)
FMODSoundSetGroup(global.Commentary,2)
FMODSoundSetMaxVolume(global.Commentary,1)
global.CommentaryInstance=FMODSoundPlay(global.Commentary,1)

if global.CommentaryInstance>0 { FMODInstanceSetPaused(global.CommentaryInstance,0) }
