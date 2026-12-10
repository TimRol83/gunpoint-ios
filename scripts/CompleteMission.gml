if argument0!=1 { //Mission wasn't already completed
    oInventory.NewMission=true 
    return 1
} else {
    oInventory.NewMission=false   
    return argument0
}    
