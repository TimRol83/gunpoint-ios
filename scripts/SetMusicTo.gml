if instance_exists(oLoops) {
    if oLoops.Music!=argument0 {
        oLoops.Music=argument0
        oLoops.Reboot=true //Will load tracks then
        oInventory.BlackOut=true
    }
}
