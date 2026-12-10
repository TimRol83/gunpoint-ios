if (!variable_instance_exists(id, "MyArrow")) MyArrow = noone;
if MyArrow=noone {
    MyArrow=instance_create(x,y,oOffScreenArrow)
MyArrow.Direction=""
    Inset=3
} else {
    MyArrow.visible=false
    MyArrow.x=x
    MyArrow.y=y
    if bbox_left>view_xview[0]+view_wview[0] { //My left edge is further right than the right side of the screen
        MyArrow.visible=true
        MyArrow.Direction="Right"
        MyArrow.x=view_xview[0]+view_wview[0]-Inset
    }
    if bbox_right<view_xview[0] { //My right edge is further left than the left side of the screen
        MyArrow.visible=true
        MyArrow.Direction="Left"
        MyArrow.x=view_xview[0]+Inset
    }
    if bbox_bottom<view_yview[0] { //My bottom edge is higher than the top of the screen
        MyArrow.visible=true
        MyArrow.Direction="Up"
        MyArrow.y=view_yview[0]+Inset
    }
    if bbox_top>view_yview[0]+view_hview[0] { //My top edge is lower than the bottom of the screen
        MyArrow.visible=true
        MyArrow.Direction="Down"
        MyArrow.y=view_yview[0]+view_hview[0]-Inset
    }
}
