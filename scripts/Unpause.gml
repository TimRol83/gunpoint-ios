Paused=false
instance_activate_all()
//oLoops.Reboot=true //Not convinced this is needed anymore
oInventory.Menu="Main"
if !instance_exists(oLoops) { instance_create(0,0,oLoops) }
oLoops.CrosslinkMusic=false
