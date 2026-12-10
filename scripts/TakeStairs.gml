Direction=argument0


    
    if oInventory.Selection=2 {    
            oInventory.Selection=1
            sound_play(aCrosslinkOff)
    }

    StairsAnimation=instance_create(TheseStairs.x,TheseStairs.y+TheseStairs.CenterOffset,oStairEnter)
    StairsAnimation.sprite_index=StairEnter
    StairsAnimation.image_speed=0.3   
    StairClimb=true

    if Direction="Up" {
        StairExitY=y-(bbox_bottom-TheseStairs.Upstairs.bbox_bottom)
        StairExitX=TheseStairs.Upstairs.x
    } else if Direction="Down" {
        StairExitY=y-(bbox_bottom-TheseStairs.Downstairs.bbox_bottom)
        StairExitX=TheseStairs.Downstairs.x
    }
