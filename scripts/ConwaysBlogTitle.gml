
    scr_set_halign(fa_center)
    scr_set_font(fMissionText)
    draw_set_alpha(1)
    draw_set_color(c_black) //Bubble
    
    draw_rectangle(LeftBoxX+BoxWidth+10,BlogTitleTop,RightBoxX-10,BlogTitleBottom,false)
    
    draw_set_color(c_white) 
    draw_set_alpha(1)
    scr_draw_text(x-52,BlogTitleTop+5,"Compose new blog post:")
    scr_set_halign(fa_left)
