 MaxSpeed=4
    if Contact="Down" { 
        OldImageIndex=image_index
        OldBase=bbox_bottom
        sprite_index=sPlayer 
        y=y+(OldBase-bbox_bottom)
        image_index=OldImageIndex
    }
        KeyControls=true //Might need to check that we're coming from crosslink mode
        MouseControls=true
        tile_layer_hide(900000)
        tile_layer_hide(899990)
        tile_layer_show(-65)
        depth=-64

    background_visible[0]=true
    background_visible[1]=true
    background_visible[2]=true
    background_visible[3]=true
    
    background_visible[4]=false
    background_visible[5]=false
    background_visible[6]=false
    background_visible[7]=false
    background_color=global.BackgroundColour
    
    if oInventory.Selection=2 { //Not coming from gun pose
        sound_play(aCrosslinkOff)
    }
    oInventory.OldSelection=1
    oInventory.Selection=1
            //Save when switching out of Crosslink mode

