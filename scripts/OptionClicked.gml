OptionBottom=OptionTop+OptionHeight

if mouse_x>OptionLeft && mouse_x<OptionRight && mouse_y>OptionTop && mouse_y<OptionBottom {
    OptionColour=c_gray
} else {
    OptionColour=c_black
}

draw_set_color(OptionColour)
draw_set_alpha(0.5)

draw_rectangle(OptionLeft,OptionTop,OptionRight,OptionBottom,false)

draw_set_color(c_white)
draw_set_alpha(1)
scr_set_halign(fa_center)

if argument1=true { ExtraText="On" } else { ExtraText="Off" }

scr_draw_text(floor((OptionLeft+OptionRight)/2),floor((OptionTop+OptionBottom)/2)-10,argument0+" "+ExtraText)

scr_set_halign(fa_left)

OptionTop=OptionTop+OptionHeight+Margin

if OptionColour=c_gray {
    if mouse_check_button_released(mb_left) && oInventory.ClickedSomething=false {
        sound_play(aThunk)
        oInventory.ClickedSomething=true
        return true
    } else {
        return false
    }
} else {
    return false
}

