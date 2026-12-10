
        if !position_meeting(x,y+1,oSolid) && !position_meeting(x,y+1,oGlass) { //No ground beneath our center of gravity
            if !place_meeting(bbox_left,y+1,oSolid) { //Room to fall left
                x=bbox_left
                State="Falling"
                ChangeSpriteTo(FallingSprite,"Right","Bottom")
                gravity=theGravity
            } else if !place_meeting(bbox_right,y+1,oSolid) { //Room to fall right
                x=bbox_right
                State="Falling"
                ChangeSpriteTo(FallingSprite,"Left","Bottom")
                gravity=theGravity
            }
        }
