if (!variable_instance_exists(id, "OldDepth")) OldDepth = depth;
if oInventory.Selection=2 {
    if OldDepth = depth { //We've only just switched
        depth=-3000
    }
    Sprite=argument0
    Index=ColourCode
} else {
    depth=OldDepth
    Sprite=sprite_index
    Index=image_index
}
draw_sprite(Sprite,Index,x,y)
