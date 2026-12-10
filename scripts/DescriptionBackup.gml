//if room!=MissionInterface {CrashNowPlease=OutlineLeft}
if global.DescriptionsEnabled=true {
UseCustomOutline=false
if CloseToMouse(self.id) && visible=true && oTutorial.Priority<2 {

    ShowMyThing=false
    if oTutorial.Text="" or !instance_exists(oTutorial.ClosestThing) { //nothing's already being described.
        ShowMyThing=true
    } else { //something's already being described
        
        //Find our true logical center points, because x,y coordinates can be unintuitive due to origin placements
        MyCenterX=(bbox_left+bbox_right)/2
        MyCenterY=(bbox_top+bbox_bottom)/2
        TheirCenterX=(oTutorial.ClosestThing.bbox_left+oTutorial.ClosestThing.bbox_right)/2
        TheirCenterY=(oTutorial.ClosestThing.bbox_top+oTutorial.ClosestThing.bbox_bottom)/2
        
        if point_distance(MyCenterX,MyCenterY,mouse_x,mouse_y) < point_distance(TheirCenterX,TheirCenterY,mouse_x,mouse_y) { //Am I closer though?
            ShowMyThing=true
        }
    }
    if ShowMyThing=true {
            oTutorial.ClosestThing=self.id
            oTutorial.Text=argument0
            oTutorial.alarm[0]=1
            oTutorial.Priority=1
            Examined=true
    }
}
}
