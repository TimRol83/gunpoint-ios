BubbleX=argument0
BubbleY=argument1
BubbleText=argument2

if string(BubbleText)!="" { 

    draw_set_font(global.fTutorial)
    Width=string_width_ext(BubbleText,global.LineGap,global.MaxTextWidth)+global.TextMargin
    Height=string_height_ext(BubbleText,global.LineGap,global.MaxTextWidth)
    Left=floor(BubbleX-Width/2)
    Right=floor(BubbleX+Width/2)
    Bottom=floor(BubbleY+Height/2)
    Top=floor(BubbleY-Height/2)

    if mouse_x > Left && mouse_x < Right && mouse_y > Top && mouse_y < Bottom { //Cursor over option
        Alpha=1
    } else {
        Alpha=0.5
    }
    
    draw_set_alpha(Alpha)
   draw_set_color(global.Green) //Bubble
   draw_rectangle(Left,Top-2,Right,Bottom+2,false)
   draw_set_color(c_white)
    draw_set_alpha(1)
    //Text
   draw_text_ext(Left+10,Top,BubbleText,global.LineGap,global.MaxTextWidth)
   
}
