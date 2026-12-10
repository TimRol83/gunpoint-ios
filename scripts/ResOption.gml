if argument0 > global.NativeWidth or argument1>global.NativeHeight { TextAlpha=0.3 } else { TextAlpha=1 }

OptionBottom=OptionTop+OptionHeight

if mouse_x>OptionLeft && mouse_x<OptionRight && mouse_y>OptionTop && mouse_y<OptionBottom {
    OptionColour=c_gray
} else {
    OptionColour=c_black
}

if global.WindowWidth=argument0 && global.WindowHeight=argument1 { draw_set_alpha(1) } else { 
    draw_set_alpha(0.5) 
    if OptionColour=c_gray {
        if mouse_check_button_released(mb_left) && oInventory.ClickedSomething=false {
            oInventory.ClickedSomething=true
            ResChosen=true 
            sound_play(aThunk)
            global.WindowWidth=argument0
            global.WindowHeight=argument1
        }
    }
}

draw_set_color(OptionColour)

draw_rectangle(OptionLeft,OptionTop,OptionRight,OptionBottom,false)

draw_set_color(c_white)
draw_set_alpha(TextAlpha)
scr_set_halign(fa_center)

ResSuggested=""
if argument0*2=global.NativeWidth && argument1*2=global.NativeHeight { ResSuggested=" - Suggested" }
if (global.NativeWidth=1920 && global.NativeHeight=1200) or
(global.NativeWidth=1920 && global.NativeHeight=1080) {
    if argument0=1280 && argument1=720 { ResSuggested=" - Suggested" }
}

scr_draw_text(floor((OptionLeft+OptionRight)/2),floor((OptionTop+OptionBottom)/2)-5,string(argument0)+"x"+string(argument1)+ResSuggested)

scr_set_halign(fa_left)



OptionTop=OptionTop+OptionHeight+Margin

