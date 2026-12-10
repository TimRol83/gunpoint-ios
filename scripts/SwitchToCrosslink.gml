
if global.Crosslink=false { exit }
    
    if oInventory.OldSelection!=2 { //Just switching now
        if Contact="Down" {
            PreserveBottom()
            sprite_index=sPlayerCrosslink
            image_speed=0.3
            RestoreBottom()
        }
        MouseControls=false
        tile_layer_show(900000)
        tile_layer_show(899990)
        tile_layer_hide(-65)
        depth=-4000

    background_visible[4]=true
    background_visible[5]=true
    background_visible[6]=true
    background_visible[7]=true

    background_visible[0]=false
    background_visible[1]=false
    background_visible[2]=false
    background_visible[3]=false
    
    background_color=global.CrosslinkBackgroundColour
    
        oInventory.OldSelection=2
        oInventory.Selection=2

    }
    
    
