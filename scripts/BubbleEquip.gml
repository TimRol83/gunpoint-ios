BubbleX=argument0
BubbleY=argument1
BubbleText=argument2

if string(BubbleText)!="" { 

    scr_set_font(fTutorial)
    Width=scr_string_width_ext(BubbleText,global.LineGap,global.MaxTextWidth)+global.TextMargin
    Height=scr_string_height_ext(BubbleText,global.LineGap,global.MaxTextWidth)
    Left=floor(BubbleX-Width)
    Right=floor(BubbleX)
    Bottom=floor(BubbleY+Height/2)
    Top=floor(BubbleY-Height/2)

    if mouse_x > Left && mouse_x < Right && mouse_y > Top && mouse_y < Bottom { //Cursor over option
        OptionColour=make_color(80,80,80)
    } else {
        OptionColour=c_black
    }
    
    draw_set_alpha(0.5)
   draw_set_color(OptionColour) //Bubble
   draw_rectangle(Left,Top-2,Right,Bottom+2,false)
   draw_set_color(c_white)
    draw_set_alpha(1)
    scr_set_halign(fa_right)
    //Text
   scr_draw_text_ext(Right-10,Top,BubbleText,global.LineGap,global.MaxTextWidth)
   
    scr_set_halign(fa_left)
   
}
