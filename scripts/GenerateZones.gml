if Objects[i]=oZone {
    instance_create(ObjectX[i],ObjectY[i],oLightness)
    instance_create(ObjectX[i],ObjectY[i],oSoundZone)
    with oZone { instance_destroy() }          
} else if Objects[i]=oZoneDark {
    instance_create(ObjectX[i],ObjectY[i],oDarkness)
    instance_create(ObjectX[i],ObjectY[i],oSoundZone)   
    with oZoneDark { instance_destroy() }                 
} else if Objects[i]=oZone768 {
    instance_create(ObjectX[i],ObjectY[i],oLightness)
    instance_create(ObjectX[i],ObjectY[i],oSoundZone)   
    instance_create(ObjectX[i],ObjectY[i],o768)  
    with oZone768 { instance_destroy() }                           
} else if Objects[i]=oZoneDark768 {
    instance_create(ObjectX[i],ObjectY[i],oDarkness)
    instance_create(ObjectX[i],ObjectY[i],oSoundZone)   
    instance_create(ObjectX[i],ObjectY[i],o768)  
    with oZoneDark768 { instance_destroy() }                
} else if Objects[i]=oElevatorButtonGeneric {
    instance_create(ObjectX[i]-32,ObjectY[i],oElevatorDoors)    
} else if Objects[i]=oElevator {
    instance_create(ObjectX[i],ObjectY[i],oElevatorOutline)
}
    /* old
    Objects[i]=oFloorWide {
    instance_create(ObjectX[i]+256,ObjectY[i]-64,oLightness)
    instance_create(ObjectX[i]+256,ObjectY[i]-64,oSoundZone)            
} else if Objects[i]=oFloor768 or Objects[i]=oFloor768Light  {
    instance_create(ObjectX[i]+384,ObjectY[i]-64,oLightness)
    instance_create(ObjectX[i]+384,ObjectY[i]-64,oSoundZone)            
    instance_create(ObjectX[i]+384,ObjectY[i]-64,o768)        
    
    */
