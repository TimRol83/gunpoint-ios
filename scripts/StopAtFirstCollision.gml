
    
        if abs(hspeed)>abs(vspeed) { //Figure out how much to move in each dimension per step
            hRatio=1
            vRatio=abs(vspeed)/abs(hspeed) //We know speed isn't zero, and hspeed is the bigger, so this can't be divide by zero.
        } else {
            hRatio=abs(hspeed)/abs(vspeed)
            vRatio=1
        }
    
        if hspeed<0 {hRatio=hRatio*-1}
        if vspeed<0 {vRatio=vRatio*-1}
        
        if hRatio != 0 { hSign=hRatio/abs(hRatio)} else { hSign=0 } //1 if positive, -1 if negative
        if vRatio != 0 { vSign=vRatio/abs(vRatio)} else { vSign=0 } //1 if positive, -1 if negative
        i=0
        while (!place_meeting(floor(x+hRatio),floor(y+vRatio),oSolid) && i<room_width/2) { 
        //This check previews the position we're about to move to, and aborts if it results in a collision
        
            x=x+hRatio //We move forwards because the position's clear
            y=y+vRatio
            i=i+1

        }
        
        //Now we know floor(x+hRatio),floor(y+vRatio) is occupied but floor(x),floor(y) is free (or this check would have quit sooner)
        
        x=floor(x) //We don't floor these sooner because it could stop the shuffling from progressing at all
        y=floor(y) //We will always end up one pixel from a collision in one direction or another
        
        //Four cases:
        
        //If we're going to hit something horizontally but not vertically
        //If we're going to hit something vertically but not horizontally
        //If we're going to hit something vertically AND horizontally - vertical gets priority
        //If we're going to hit something exactly diagonally - vertical gets priority
        
        gravity=0
