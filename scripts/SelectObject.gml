CursorObject=noone
i=0
BestDepthSoFar=99999999

do {

    NextCandidate=instance_position(mouse_x,mouse_y,all)
    
    if instance_exists(NextCandidate) {

        if NextCandidate.depth<=BestDepthSoFar { 
            CursorObject=NextCandidate 
            BestDepthSoFar=NextCandidate.depth
        }
    
        DisplacedThing[i]=NextCandidate
        OldX[i]=NextCandidate.x
        OldY[i]=NextCandidate.y
    
        NextCandidate.x=-200
        NextCandidate.y=-200
        
        i=i+1
    
    }

} until !instance_exists(NextCandidate)

if instance_exists(CursorObject) {

        j=0
        
        do {
        
            DisplacedThing[j].x=OldX[j]
            DisplacedThing[j].y=OldY[j]
            j=j+1
            
        } until j=i

      CursorOffsetX=CursorObject.x-mouse_x
      CursorOffsetY=CursorObject.y-mouse_y      
      CreatingObject=false      
        sound_play(aSuction3)      
      
}
