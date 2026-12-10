ChangeSpriteTo(sPlayerClimb,"Left","Top")

NewX=x-(bbox_right-bbox_left)-1
NewY=y-(bbox_bottom-bbox_top)-1

if AnythingBlocksHorizontalClambering() { 
    ChangeSpriteTo(sPlayerHang,"Left","Top")    
    exit 
}

x=NewX
y=NewY

hspeed=0
i=1
while !place_meeting(x+i,y,oSolid) && i<sprite_width { i=i+1 } //Shuffle along until touching the block and i < sprite_width 
x=x+(i-1)
Contact="Climbing Up"
SecondContact="NoLeft"
sprite_index=sPlayerHangToClimb
image_index=0
image_speed=0.5
Facing=1

