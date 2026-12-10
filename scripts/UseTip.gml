
if TheseThingsAreClose(self.id,oPlayer,10) && visible=true  { //
    ShowMyThing=false
    if instance_exists(oPlayer.UsableObject) { //something's already being described
        //Am I closer though?    
        if point_distance(x,y,oPlayer.x,oPlayer.y) <= point_distance(oPlayer.UsableObject.x,oPlayer.UsableObject.y,oPlayer.x,oPlayer.y) { 
            ShowMyThing=true
        }
    } else { //nothing's already being described.
        ShowMyThing=true
    }
    
    if ShowMyThing=true {
        oPlayer.UsableObject=self.id
        oPlayer.UseTipText=argument0
    }
}
