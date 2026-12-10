ChangeSpriteTo(sPlayerClimb,"Left","Bottom")

NewX=x-(bbox_right-bbox_left)-ClimbDownRange
NewY=y+(bbox_bottom-bbox_top)+1

if AnythingBlocksHorizontalClambering() { 
    ChangeSpriteTo(sPlayer,"Left","Bottom")    
    exit 
}

x=NewX
y=NewY

hspeed=0
i=1
while !place_meeting(x+i,y,oSolid) && i<sprite_width  { i=i+1 } //Shuffle along until touching the block// and i < sprite_width + ClimbDownRange
x=x+(i-1)
Contact="Climbing Down"
sprite_index=sPlayerClimbDown
image_speed=0.5
image_index=0
Facing=1

