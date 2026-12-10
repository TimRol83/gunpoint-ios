
BubbleText=argument0
//Width=argument2

if string(BubbleText)!="" { 
scr_set_font(fTutorial)

    Width=scr_string_width_ext(BubbleText,global.LineGap,global.MaxTextWidth)+global.TextMargin
    Height=scr_string_height_ext(BubbleText,global.LineGap,global.MaxTextWidth)*1.1
    Left=floor((view_xview[0]+view_wview[0]/2)-Width/2)
    Right=floor((view_xview[0]+view_wview[0]/2)+Width/2)
    Bottom=floor(view_yview[0]+view_hview[0]) //Bottom of the screen
    Top=Bottom-Height
    draw_set_alpha(GuidanceAlpha/2)
   draw_set_color(c_black)
   draw_rectangle(Left,Top,Right,Bottom,false)
   draw_set_alpha(GuidanceAlpha)
   draw_set_color(c_white)
   scr_draw_text_ext(Left+15,Top+5,BubbleText,global.LineGap,global.MaxTextWidth)
   
}
