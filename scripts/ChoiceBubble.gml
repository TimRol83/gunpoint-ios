var BubbleX, BubbleY, BubbleText;
BubbleX=argument0
BubbleY=argument1
BubbleText=argument2

if string(BubbleText)!="" { 
    scr_set_halign(fa_left)
    scr_set_font(fChoiceText)

    Width=scr_string_width_ext(BubbleText,18,800)
    Height=scr_string_height_ext(BubbleText,18,800)
    
    Left=BubbleX-5
    Right=BubbleX+Width+13
    Bottom=BubbleY+Height+5
    Top=BubbleY-5
    
    Hover=false
 
    if mouse_x > Left && mouse_x < Right && mouse_y > (Top - 6) && mouse_y < (Bottom + 6) { Hover=true }//Cursor over option 
    
    if Hover=true {
        
        if BubbleText=EndCallText {         
            OptionColour=make_color(110,170,110)
        } else if BubbleText="Case Notes" {         
            OptionColour=make_color(80,140,190)
        } else {
            OptionColour=make_color(100,100,100)
        }
        if ((mouse_check_button(mb_left) || mouse_check_button_pressed(mb_left)) && _tap_cd <= 0) { _tap_cd = 15; 
              if BubbleText=EndCallText {  
                ReallyFadeAllLoops(1)       
                if room=ActTwo1Brief && global.Demo=true {
                    BuyGame()
                } else {                
                    if EndCallText="Start mission" { sound_play(aSubway) }
                    GoToRoom(oInventory.NextMission) 
                }
              } else if BubbleText!="Case Notes" { //Anything but case notes is a dialogue option
                ChooseOption(i) //From where we are in the ShowDialogueOptions script 
              }
        }
    } else {
        if BubbleText=EndCallText {         
            OptionColour=make_color(92,148,92)
        } else if BubbleText="Case Notes" {              
            OptionColour=make_color(80,140,190)
        } else {
            OptionColour=make_color(80,80,80)
        }
    }
    
    
    draw_set_color(OptionColour)
//    draw_set_alpha(1)
    draw_set_alpha(0.5)
    draw_rectangle(Left,Top,Right,Bottom,false)
    draw_set_color(c_white) 
    draw_set_alpha(1)
    scr_draw_text_ext(Left+10,Top+5,BubbleText,18,800)
     
}
