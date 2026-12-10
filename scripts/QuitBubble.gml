var BubbleX, BubbleY, BubbleText;
BubbleX=argument0;
BubbleY=argument1;
BubbleText=argument2;

if string(BubbleText)!="" { 
scr_set_font(fTutorial)

    Width=scr_string_width_ext(BubbleText,global.LineGap,global.MaxTextWidth)+global.TextMargin
    Height=scr_string_height_ext(BubbleText,global.LineGap,global.MaxTextWidth)*1.1
    Left=floor(BubbleX-Width/2)
    Right=floor(BubbleX+Width/2)
    Bottom=floor(BubbleY+Height/2)
    Top=floor(BubbleY-Height/2)
    draw_set_alpha(1)
   draw_set_color(c_black); //Bubble
   draw_rectangle(Left-10,Top-15,Right+10,Bottom+10,false);
   draw_set_color(c_white)
    draw_set_alpha(1)
   draw_rectangle(Left-10,Top-15,Right+10,Bottom+10,true);//Border
    //Text
   scr_draw_text_ext(Left+10,Top,BubbleText,global.LineGap,global.MaxTextWidth);
   
}
