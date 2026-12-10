
draw_set_color(c_black)
draw_set_alpha(1)

ViewRight=view_xview[0]+view_wview[0]
ViewBottom=view_yview[0]+view_hview[0]
    
if view_xview[0]<0 {
    draw_rectangle(view_xview[0],view_yview[0],0,ViewBottom,false)
}
if ViewRight>room_width {
    draw_rectangle(room_width,view_yview[0],view_xview[0],ViewBottom,false)
}  
if view_yview[0]<0 {
    draw_rectangle(view_xview[0],view_yview[0],ViewRight,0,false)
}
if ViewBottom>room_height {
    draw_rectangle(view_xview[0],room_height,ViewRight,ViewBottom,false)
}

