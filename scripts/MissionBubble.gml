var BubbleX, BubbleY, BubbleX2, BubbleY2, BubbleText;
Left=floor(argument0) 
Top=floor(argument1)
Right=floor(argument2)
Bottom=floor(argument3)
BubbleText=argument4

if string(BubbleText)!="" { 

   draw_set_color(c_white) 
    draw_set_alpha(1)
   scr_set_halign(fa_left)
   scr_set_valign(fa_top)
   scr_draw_text_ext(floor(Left+99),floor(Top+10),BubbleText,MissionLineGap,Right-Left-184)//Text
   
}
