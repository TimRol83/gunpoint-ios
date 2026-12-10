Header=argument3
OptionTop=OptionTopMost+i*(OptionHeight+Margin)
if Header=false { OptionTop=OptionTop+ScrollPosition }
OptionBottom=OptionTop+OptionHeight
OptionLeft=argument0
OptionRight=argument1
Text=argument2

if Header=false && (OptionTop<OptionTopMost or OptionTop>LowestOptionPosition) { 
    Scrollable=true
    return false
    exit //Not sure if that's needed //It is, idiot.
}

if Text="Play" or Text="A+" {
    OptionColour=global.Green
} else {
    OptionColour=c_black
}

if Header=true or (mouse_x>OptionLeft && mouse_x<OptionRight && mouse_y>OptionTop && mouse_y<OptionBottom) {
    Alpha=1
} else {
    Alpha=0.5
}

draw_set_color(OptionColour)
draw_set_alpha(Alpha)

draw_rectangle(OptionLeft,OptionTop,OptionRight,OptionBottom,false)

draw_set_color(c_white)
draw_set_alpha(1)
scr_set_halign(fa_center)
scr_set_font(fArial10)

scr_draw_text(floor((OptionLeft+OptionRight)/2),floor((OptionTop+OptionBottom)/2)-7,Text)

scr_set_halign(fa_left)


if Alpha=1 && Header=false {
            return true
} else {
    return false
}

