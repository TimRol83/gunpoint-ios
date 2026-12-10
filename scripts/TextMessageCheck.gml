var BubbleX, BubbleY, BubbleText;
BubbleText=argument0
SpeakerPrefix=argument1
BubbleY=argument2


if string(BubbleText)!="" { 
    scr_set_halign(fa_left)
    scr_set_font(fMissionText)

    Width=scr_string_width_ext(BubbleText,18,BubbleWidth)
    Height=scr_string_height_ext(BubbleText,18,BubbleWidth)
 
    if SpeakerPrefix="Me:" {    
        BubbleX=PlayerBubbleX
        draw_set_color(make_color(42,42,42)) 
    } else {
        BubbleX=OtherBubbleX+(400-Width)
        draw_set_color(oTextMessage.ClientColour)
    }   
    
    Left=BubbleX-5
    Right=BubbleX+Width+10
    Bottom=BubbleY+Height+5
    Top=BubbleY-5
    Spacer=Height+40
    if Top<(TopMessageY-6) { exit } //don't draw
   
}
