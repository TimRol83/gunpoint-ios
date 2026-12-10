OptionBottom=OptionTop+OptionHeight

if mouse_x>OptionLeft && mouse_x<OptionRight && mouse_y>OptionTop && mouse_y<OptionBottom {
    OptionColour=c_gray
} else {
    OptionColour=c_black
}

draw_set_alpha(0.5)

OptionWidth=OptionRight-OptionLeft
FillRight=OptionLeft+(OptionWidth*global.MusicVolume)

draw_set_color(c_gray)
draw_rectangle(OptionLeft,OptionTop,FillRight,OptionBottom,false)
draw_set_color(c_black)
draw_rectangle(FillRight,OptionTop,OptionRight,OptionBottom,false)

draw_set_color(c_white)
draw_set_alpha(1)
scr_set_halign(fa_center)


if global.MusicVolume<0.01 { 
    VolumeReadout="Off"
    global.MusicVolume=0
} else {
    VolumeReadout=string(round(100*global.MusicVolume))+"%"
}

scr_draw_text(floor((OptionLeft+OptionRight)/2),floor((OptionTop+OptionBottom)/2)-10,"Music volume: "+VolumeReadout)

scr_set_halign(fa_left)

OptionTop=OptionTop+OptionHeight+Margin

if OptionColour=c_gray {
    if mouse_check_button_pressed(mb_left) {
        AdjustingVolume=true
    }
}

if !mouse_check_button(mb_left) { AdjustingVolume=false }

if AdjustingVolume=true {

    FillRight=mouse_x
    if FillRight<OptionLeft {FillRight=OptionLeft} else if FillRight>OptionRight {FillRight=OptionRight}
    global.MusicVolume=(FillRight-OptionLeft)/OptionWidth
    global.MusicVolumeChanged=true
    AdjustMusicVolume()

    if mouse_check_button_released(mb_left) {   
        sound_play(aThunk)
        sound_volume(aThunk,global.MusicVolume)
    }
        
}
