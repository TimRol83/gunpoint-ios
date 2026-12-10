Reboot=false
oInventory.BlackOut=false

sound_stop(aRain)
sound_stop(aRainIndoors)
sound_stop(aVibrate)

RainOutdoors=false
RainIndoors=false
PlayerSpotted=false
NormalMusic=false
CrosslinkMusic=false

if Raining=true { Rain() }

UnloadAllLoops()
if (oLoops.Music != noone) {
    SetMusicTo(oLoops.Music);
}
SetMusicFile()
