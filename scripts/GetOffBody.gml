HopDirection=argument0

if instance_exists(Opponent) {

    if Opponent.Witness=false {
        Opponent.Witness=true
        oRatings.Witnesses=oRatings.Witnesses+1
    }
   
   if Opponent.State = "Pinned" {
        
        oPlayer.Speech=""
        Opponent.State="Stunned"
        Opponent.OutCount=60 //Time to get back up, replace with animation later
        Opponent.DestinationY=Opponent.Floor //Guard pretty much knows the intruder is on his floor, and indeed his chest.
        
   } else { //If they're not pinned, assume we knocked them out
        KnockThisGuyOut(Opponent)
   }
   
    gravity=theGravity

    if HopDirection="Up" {
        y=y-10
    } else {
        ChangeSpriteTo(sPlayer,"Bottom","Left")
        KeyControls=true
        Contact="Down"
        //if HopDirection="Left" {x=x-10}
    }

}
