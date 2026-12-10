if Examined=false && global.HighlightObjectives=true && oInventory.Selection!=2 {
            draw_set_color(c_white)
            draw_set_alpha(0.8)
            OldDepth=depth
            depth=-99999
            CustomOutline(argument0,oTutorial.OutlineMargin) 
            depth=OldDepth
}

if TheseThingsAreClose(argument0,oPlayer,10) {
    Examined=true
}
