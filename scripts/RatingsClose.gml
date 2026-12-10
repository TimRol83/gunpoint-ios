

BubbleText=argument4

if string(BubbleText)!="" { 

    scr_set_font(fMissionText)
    
    Left=round(argument0)
    Right=round(argument2)
    Top=round(argument1)
    Bottom=round(argument3)
    
    if mouse_x<Right && mouse_x>Left && mouse_y>Top && mouse_y < Bottom { 
        draw_set_color(c_black) 
        draw_set_alpha(1)
        if mouse_check_button_released(mb_left) { 
            if oInventory.NextMission=Editor {
                ReturnToEditor()
            } else {
                GoToRoom(oInventory.NextMission) 
            }
        }
    } else { 
        draw_set_color(c_black) 
        draw_set_alpha(0.5)
    }
   
   draw_rectangle(Left,Top,Right,Bottom,false)
   draw_set_color(c_white)
    draw_set_alpha(1)
    scr_set_halign(fa_center)    
    scr_set_valign(fa_middle)    
    scr_draw_text_ext(round((Left+Right)/2),round((Top+Bottom)/2),BubbleText,global.LineGap,global.MaxTextWidth) 
    scr_set_valign(fa_top)    
    scr_set_halign(fa_left)    
   
}
