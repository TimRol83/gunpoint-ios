for (i=0; i<instance_number(oGunman); i=i+1) {

    Gunman=instance_find(oGunman,i)
    if Gunman.State="Guarding" && abs(Gunman.y-argument1)<64 && Gunman.Type!="Sniper" { //We only care about guards on the same floor
        if (Gunman.x<argument0 && Gunman.image_xscale=-1) or (Gunman.x>argument0 && Gunman.image_xscale=1) { //Gunman is on the left, and facing left, or right and facing right.
            if point_distance(argument0,argument1,Gunman.x,Gunman.y)<argument2 { //Within hearing range
                Gunman.image_xscale=Gunman.image_xscale*-1 //Turn around
            }
        }
    }
    
}
  
