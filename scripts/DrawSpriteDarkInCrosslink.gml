if oInventory.Selection=2 { 
    GuardDrawFilter=c_black 
} else  { 
    GuardDrawFilter=c_white 
} 

draw_sprite_ext(sprite_index,floor(image_index),x,y,image_xscale,image_yscale,0,GuardDrawFilter,1) //Just draw the normal sprite normally, always

