
if global.ShowUseTips=true { 
 
    BubbleX=oPlayer.x
    BubbleText=argument0

    if string(BubbleText)!="" { 
    
    scr_set_font(fTutorialBold)    
    Width=scr_string_width_ext(BubbleText,global.LineGap,global.MaxTextWidth)+global.TextMargin
    Height=scr_string_height_ext(BubbleText,global.LineGap,global.MaxTextWidth)
    Left=floor(BubbleX-Width/2)
    Right=floor(BubbleX+Width/2)
    Top=floor(oPlayer.bbox_bottom+10)
    Bottom=Top+Height
    
    if oTutorial.UseTipAlpha<1 { oTutorial.UseTipAlpha=oTutorial.UseTipAlpha+1/30 }
    if oTutorial.UseTipAlpha<0 { draw_set_alpha(0) } else { draw_set_alpha(0.7*oTutorial.UseTipAlpha) } //We'll set it negative if we want a delay before fading in
    draw_set_color(c_black) //Bubble
    draw_rectangle(Left,Top-4,Right-10,Bottom,false)
    draw_set_color(oPlayer.UseTipColour)
    draw_set_alpha(oTutorial.UseTipAlpha)
    scr_draw_text_ext(Left+5,Top,BubbleText,global.LineGap,global.MaxTextWidth)
    }
    
}
