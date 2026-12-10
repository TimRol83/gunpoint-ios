if instance_exists(oLaptop) { oLaptop.alarm[1]=room_speed*0.4 }
sound_play(aLaptopShut)
if instance_exists(oSubwayGeneric) { oSubwayGeneric.LaptopsLeft=oSubwayGeneric.LaptopsLeft-1 }
if instance_exists(oRatings) { oRatings.LaptopsFound=oRatings.LaptopsFound+1 }

