var BubbleX, BubbleY, BubbleText, TextColour;
BubbleX=argument0
BubbleY=argument1
BubbleText=argument2
TextColour=argument3

if string(BubbleText)!="" { 

    scr_set_font(fArial10)
    scr_set_halign(fa_center)
    draw_set_color(TextColour)
    draw_set_alpha(1)
    scr_draw_text_ext(BubbleX,BubbleY,BubbleText,global.LineGap+3,600);
    scr_set_halign(fa_left)
   
}
