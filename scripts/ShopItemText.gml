var BubbleX, BubbleY, BubbleText, TextColour;
BubbleX=argument0
BubbleY=argument1
BubbleText=argument2
TextColour=argument3

if string(BubbleText)!="" { 

    scr_set_font(fArial10)
    Width=scr_string_width_ext(BubbleText,global.LineGap,150)+global.TextMargin
    Height=scr_string_height_ext(BubbleText,global.LineGap,150)*1.1
    Left=floor(BubbleX-Width/2)
    Right=floor(BubbleX+Width/2)
    Bottom=floor(BubbleY)
    Top=floor(BubbleY-Height)
    draw_set_color(TextColour)
    draw_set_alpha(1)
   scr_draw_text_ext(Left+10,Top,BubbleText,global.LineGap,150);
   
}
