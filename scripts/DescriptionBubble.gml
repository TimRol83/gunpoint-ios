var BubbleX, BubbleY, BubbleText;
BubbleX=argument0
BubbleY=argument1
BubbleText=argument2

if string(BubbleText)!="" && global.ShowTutorials=true  { 
scr_set_font(fTutorial)

    Width=scr_string_width_ext(BubbleText,global.LineGap,global.MaxTextWidth)+global.TextMargin
    Height=scr_string_height_ext(BubbleText,global.LineGap,global.MaxTextWidth)*1.1
    DLeft=floor(BubbleX-Width/2)
    DRight=floor(BubbleX+Width/2)
    DBottom=argument1-18
    DTop=DBottom-Height-2
    draw_set_alpha(0.7)
   draw_set_color(c_black); //Bubble
   draw_rectangle(DLeft,DTop-5,DRight,DBottom,false)
   if instance_exists(oTutorial) && oInventory.Selection=2 { draw_set_color(oTutorial.TextColour) } else {draw_set_color(c_white)}
   draw_set_alpha(1)
   scr_draw_text_ext(DLeft+10,DTop,BubbleText,global.LineGap,global.MaxTextWidth)
   //oTutorial.TextColour=c_white Moved this to alarm[0], so just connected text retains its flavour collour
   
}
