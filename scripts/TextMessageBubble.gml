BubbleWidth=400; Bubblewidth=400;
var BubbleX, BubbleY, BubbleText;
BubbleText=argument0
SpeakerPrefix=argument1
BubbleY=argument2

if string(BubbleText)!="" { 
    scr_set_halign(fa_left)
    scr_set_font(fMissionText)

    Width=scr_string_width_ext(BubbleText,18,BubbleWidth)
    Height=scr_string_height_ext(BubbleText,18,BubbleWidth)
 
    if SpeakerPrefix="Me:" or room=Epilogue {    
        BubbleX=PlayerBubbleX
        //draw_set_color(make_color(42,42,42)) 
        Arrow=sLeftSpeechArrow
    } else {
        BubbleX=OtherBubbleX+(400-Width)
        //draw_set_color(oTextMessage.ClientColour)
        Arrow=sRightSpeechArrow
    }   
    
    Left=BubbleX-5
    Right=BubbleX+Width+10
    Bottom=BubbleY+Height+5
    Top=BubbleY-5
 
    if SpeakerPrefix="Me:" or room=Epilogue {   
        ArrowX=Left-1
    } else {
        ArrowX=Right+1
    }   
    
    if Top<(TopMessageY-6) or Bottom > LineYMax + 6 { exit } //don't draw
    //draw_set_alpha(1)
    
    draw_set_alpha(oTextMessage.BackgroundAlpha)
    draw_set_color(c_black) //Bubble
    if room!=Epilogue { 
        draw_rectangle(Left,Top,Right,Bottom,false) 
        draw_sprite_ext(Arrow,0,ArrowX,round((Top+Bottom)/2),1,1,0,c_white,oTextMessage.BackgroundAlpha)
    }
    
    draw_set_color(c_white) 
    draw_set_alpha(1)
    scr_draw_text_ext(Left+10,Top+5,BubbleText,18,BubbleWidth)
    Spacer=Height+40
   
}
