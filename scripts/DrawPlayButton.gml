
    Left=Right+Margin//Inherited from SAveButton
    Right=Left+scr_string_width(argument0)+Margin*2
    
    
    draw_set_color(c_black)

    if mouse_x>Left && mouse_x<Right && mouse_y>Top && mouse_y<Bottom { //cursor was on my icon
        draw_set_color(c_white)
        IconHover=true
        if mouse_check_button_pressed(mb_left) { //Mouse was clicked
            SwitchToPlayMode()
            sound_play(aThunk)
        }    
    }
    
    draw_set_alpha(0.2)    
    draw_rectangle(Left,Top,Right,Bottom,false)
    draw_set_alpha(1)
    draw_rectangle(Left,Top,Right,Bottom,true)
    draw_set_color(c_white)
    scr_draw_text(Left+Margin,Top+round(Margin/2),argument0)
    
