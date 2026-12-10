if ButtonObject[0]!=noone {

  i=StartButtonsFrom
  ButtonColumns=0
  ButtonsPerColumn=0 //Unknown, doesn't matter until ButtonColumns>0
    
  do {
    
    Left=view_xview[0]+Border+((ButtonSize+Margin)*ButtonColumns)
    Right=Left+ButtonSize
    RightmostButton=Right
    Top=view_yview[0]+Border+YOffset+(Margin+ButtonSize)*(i-StartButtonsFrom-(ButtonsPerColumn*ButtonColumns))
    Bottom=Top+ButtonSize
    
    if Bottom>view_yview[0]+view_hview[0] { //Clipped off the bottom
        ButtonColumns=ButtonColumns+1
        if ButtonsPerColumn=0 { ButtonsPerColumn=i-StartButtonsFrom } //Only set this once
        //Recalculate
        Top=view_yview[0]+Border+YOffset+(Margin+ButtonSize)*(i-StartButtonsFrom-(ButtonsPerColumn*ButtonColumns))
        Bottom=Top+ButtonSize
        Left=view_xview[0]+Border+((ButtonSize+Margin)*ButtonColumns)
        Right=Left+ButtonSize
    }
    
    Left=view_xview[0]+Border+((ButtonSize+Margin)*ButtonColumns)
    Right=Left+ButtonSize
    Top=view_yview[0]+Border+YOffset+(Margin+ButtonSize)*(i-StartButtonsFrom-(ButtonsPerColumn*ButtonColumns))
    Bottom=Top+ButtonSize
    
    MyX=round((Left+Right)/2)-SpriteOffsetX[i]*SpriteScale[i]
    MyY=round((Top+Bottom)/2)-SpriteOffsetY[i]*SpriteScale[i]

    draw_set_color(c_white)

    if mouse_x>Left && mouse_x<Right && mouse_y>Top && mouse_y<Bottom { //cursor was on my icon
        draw_set_color(HoverColour)
        IconHover=true
        if mouse_check_button_pressed(mb_left) && TextSelected=false { //Mouse was clicked
            CursorObject=instance_create(mouse_x,mouse_y,ButtonObject[i])
            CursorObject.EditorIndex=TotalObjects  //If we have 0 objects, this first one is object 0
            TotalObjects=TotalObjects+1 //And now we have 1 object
            Objects[TotalObjects]=noone //Define the next item in this array so we don't hit an error if we try to check it.
            CursorOffsetX=0
            CursorOffsetY=0
            CreatingObject=true
            SelectedObject=ButtonObject[i]
            sound_play(aSuction3)
        }
        if ButtonText[i]!="" { 
            DescriptionBubble(view_xview+view_wview/2,view_yview+view_hview,ButtonText[i])
        }
    
    }

    if SelectedObject=ButtonObject[i] { draw_set_color(HoverColour) }
    
    draw_set_alpha(0.2)
    
    draw_rectangle(Left,Top,Right,Bottom,false)
    draw_set_alpha(1)
    draw_sprite_ext(ButtonSprite[i],0,MyX,MyY,SpriteScale[i],SpriteScale[i],0,c_white,1)
    
    i=i+1

  } until ButtonObject[i]=noone

}

