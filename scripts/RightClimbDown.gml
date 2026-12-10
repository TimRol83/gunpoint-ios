ChangeSpriteTo(sPlayerHang,"Right","Bottom")

NewY=y+(bbox_bottom-bbox_top)+1
NewX=x+(bbox_right-bbox_left)+1

if AnythingBlocksVerticalClambering() { 
    ChangeSpriteTo(sPlayerClimb,"Right","Bottom")    
    exit 
}

x=NewX
y=NewY

vspeed=0
gravity=0
i=1
while !place_meeting(x,y-i,oSolid) && i<sprite_height  { i=i+1 } //Shuffle along until touching the block and i < sprite_height
y=y-(i-1)
Contact="Climbing Down"
SecondContact="NoDown"
sprite_index=sPlayerClimbToHang
image_speed=0.5
image_index=0
Facing=1

