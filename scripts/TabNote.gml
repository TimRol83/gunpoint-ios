
BubbleText=argument1

if string(BubbleText)!="" { 
    draw_set_font(global.fMissionText)
    
    Left=round(argument0)
    
   draw_set_color(c_gray)
    draw_set_alpha(1)
    draw_set_halign(fa_center)    
    draw_text_ext(Left+round(ItemWidth/2),round(y+27),BubbleText,global.LineGap+0.5,global.MaxTextWidth)
    draw_set_halign(fa_left)    
   
}
