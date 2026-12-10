var BubbleX, BubbleY, BubbleText;
BubbleX=argument0
BubbleY=argument1
BubbleText=argument2

if string(BubbleText)!="" { 
    scr_set_halign(fa_center)
    scr_set_font(fChoiceText)

    Width=scr_string_width_ext(BubbleText,18,800)
    Height=scr_string_height_ext(BubbleText,18,800)
    
    Left=BubbleX-round(Width/2)-10
    Right=Left+Width+20
    Bottom=BubbleY+Height+5
    Top=BubbleY-5
    
    draw_set_color(make_color(80,80,80))
    
    draw_set_alpha(0.5)
    draw_rectangle(Left,Top,Right,Bottom,false)
    draw_set_color(c_white) 
    draw_set_alpha(1)
    scr_draw_text_ext(BubbleX,Top+5,BubbleText,18,800)
    scr_set_halign(fa_left)
     
}
