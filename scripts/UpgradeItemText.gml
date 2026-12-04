var BubbleX, BubbleY, BubbleText, TextColour;
BubbleX=argument0
BubbleY=argument1
BubbleText=argument2
TextColour=argument3

if string(BubbleText)!="" { 

    draw_set_font(global.fArial10)
    draw_set_halign(fa_center)
    draw_set_color(TextColour)
    draw_set_alpha(1)
    draw_text_ext(BubbleX,BubbleY,BubbleText,global.LineGap+3,150);
    draw_set_halign(fa_left)
   
}
