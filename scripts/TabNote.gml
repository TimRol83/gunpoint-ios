
BubbleText=argument1

if string(BubbleText)!="" { 
    scr_set_font(fMissionText)
    
    Left=round(argument0)
    
   draw_set_color(c_gray)
    draw_set_alpha(1)
    scr_set_halign(fa_center)    
    scr_draw_text_ext(Left+round(ItemWidth/2),round(y+27),BubbleText,global.LineGap+0.5,global.MaxTextWidth)
    scr_set_halign(fa_left)    
   
}
