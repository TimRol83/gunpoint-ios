Left=argument0
Top=argument1
Width=argument2
Height=argument3
Text=argument4

Right=Left+Width
Bottom=Top+Height

Clicked=false

if mouse_x<Right && mouse_x>Left && mouse_y>Top && mouse_y < Bottom {     //Selected
    draw_set_color(c_gray) 
    draw_set_alpha(0.5)
} else { 
    draw_set_color(c_black) 
    draw_set_alpha(TabAlpha)
}

draw_rectangle(Left,Top,Right,Bottom,false)

draw_set_color(c_white)
draw_set_alpha(1)
scr_set_halign(fa_center)  
scr_set_font(fMissionText)  
scr_draw_text_ext(Left+round(Width/2),round(Top+10),Text,global.LineGap,global.MaxTextWidth)
scr_set_halign(fa_left)    





