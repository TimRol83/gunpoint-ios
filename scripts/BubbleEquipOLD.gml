scr_set_font(fTutorial)

    Width=scr_string_width_ext(BubbleText,global.LineGap,global.MaxTextWidth)+global.TextMargin
    Height=scr_string_height_ext(BubbleText,global.LineGap,global.MaxTextWidth)*1.1
    Left=floor(BubbleX-Width)
    Right=BubbleX
    Bottom=floor(BubbleY+Height/2)
    Top=floor(BubbleY-Height/2)
    
    if mouse_x > Left && mouse_x < Right && mouse_y > Top && mouse_y < Bottom { //Cursor over option
        OptionColour=make_color(80,80,80)
    } else {
        OptionColour=c_black
    }
    draw_set_alpha(1)
   draw_set_color(OptionColour); //Bubble
   draw_rectangle(Left,Top-Height*0.3,Right,Bottom,false);
   draw_set_color(c_white)
    draw_set_alpha(1)
   //draw_roundrect(Left,Top,Right,Bottom,true);//Border
    //Text
   scr_draw_text_ext(Left+10,Top,BubbleText,global.LineGap,global.MaxTextWidth);
