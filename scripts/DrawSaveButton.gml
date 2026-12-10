
    Left=TextX
    Right=Left+scr_string_width(argument0)+Margin*2
    Top=TextY+TextHeight+Margin
    Bottom=Top+scr_string_height(argument0)+Margin
    YOffset=YOffset+scr_string_height(argument0)+Margin*2
    

    
    draw_set_color(c_black)

    if mouse_x>Left && mouse_x<Right && mouse_y>Top && mouse_y<Bottom { //cursor was on my icon
        draw_set_color(c_white)
        IconHover=true
        if mouse_check_button_pressed(mb_left) { //Mouse was clicked
            SaveAsTypedName()
        }    
    }
    
    draw_set_alpha(0.2)
    
    draw_rectangle(Left,Top,Right,Bottom,false)
    draw_set_alpha(SaveAlpha)
    draw_rectangle(Left,Top,Right,Bottom,true)
    draw_set_color(c_white)
    scr_draw_text(Left+Margin,Top+round(Margin/2),argument0)
    
