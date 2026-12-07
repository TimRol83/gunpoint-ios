
if instance_exists(oGuidanceLoadMenu) { with (oGuidanceLoadMenu) { instance_destroy() } }
oInventory.Paused=true
oInventory.SaveText="Save progress"
if (instance_exists(oRatings) && variable_instance_exists(oRatings, "Violence")) {
    oInventory.Violence=oRatings.Violence
    oInventory.PunchMax=oRatings.PunchMax
    oInventory.Noise=oRatings.Noise
    oInventory.Witnesses=oRatings.Witnesses
    oInventory.Time=oRatings.Time
    oInventory.TimeBest=oRatings.TimeBest
} else {
    oInventory.Violence=-1
}

if (instance_exists(oLoops) && variable_instance_exists(oLoops, "Music")) {
    oInventory.Music=oLoops.Music
}

with (oInventory) { instance_deactivate_all(true) }
