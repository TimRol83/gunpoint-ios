
    if CategoriesXOffset+string_width(argument0)>view_xview[0]+view_wview[0] { //If this button is gonna clip off the edge
        CategoriesXOffset=TextX+TextWidth+Margin //Original value
        CategoriesYOffset=CategoriesYOffset+string_height(argument0)+Margin
    }
    Left=CategoriesXOffset
    Right=Left+string_width(argument0)+CategoryMargin*4
    Top=view_yview[0]+Border+CategoriesYOffset
    Bottom=Top+string_height(argument0)+CategoryMargin*2
    BottommostCategory=Bottom
    
    CategoriesXOffset=Right+CategoryMargin*2
    
    draw_set_color(c_black)

    if mouse_x>Left && mouse_x<Right && mouse_y>Top && mouse_y<Bottom { //cursor was on my icon
        draw_set_color(c_white)
        IconHover=true
        if mouse_check_button_pressed(mb_left) { //Mouse was clicked
            StartButtonsFrom=argument1
        }
        if argument2!="" { ImportantTutorial(argument2,1,2) }
    
    }

    if StartButtonsFrom=argument1 { draw_set_color(c_white) }
    
    draw_set_alpha(0.2)
    
    draw_rectangle(Left,Top,Right,Bottom,false)
    draw_set_alpha(1)
    draw_set_color(c_white)
    draw_text(Left+CategoryMargin*2,Top+CategoryMargin+1,argument0)
    
