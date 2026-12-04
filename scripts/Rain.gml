if instance_exists(oLoops) {
    oLoops.Raining=true
    sound_loop(aRain)
    sound_loop(aRainIndoors)
    sound_volume(aRain,0)
    sound_volume(aRainIndoors,0)
    oLoops.RainOutdoors=false //Don't think either are playing, or we'll never fade the right one in
    oLoops.RainIndoors=false
}
