if (!instance_exists(oInventory)) { instance_create(0,0,oInventory); }
NextRoomIndex=argument0

if global.Fullscreen=1 {
    NextRoomWidth=global.WindowWidth
    NextRoomHeight=global.WindowHeight
    global.screenWidth=global.WindowWidth
    global.screenHeight=global.WindowHeight
} else {
    NextRoomWidth=global.WindowWidth
    NextRoomHeight=global.WindowHeight
    global.screenWidth=global.NativeWidth
    global.screenHeight=global.NativeHeight
    
}


if room_width<view_wview[0] {
    view_xview[0] = round((room_width-view_wview[0])/2)
//    wdraw=true
}

if room_height<view_hview[0] {
    view_yview[0] = round((room_height-view_hview[0])/2)
//    hdraw=true
}


room_set_view(

        NextRoomIndex, 0, true,

        0, 0, NextRoomWidth, NextRoomHeight,

        0, 0, NextRoomWidth, NextRoomHeight,

        round(NextRoomWidth / global.BorderFactorX), 
        
        round(NextRoomHeight / global.BorderFactorY), 
        
        global.PanSpeed, global.PanSpeed, oPlayer

)
    
room_set_view_enabled(NextRoomIndex, true)

if oInventory.ChangingRes=true { 
    SetRes() 
}

room_goto(NextRoomIndex)
    
