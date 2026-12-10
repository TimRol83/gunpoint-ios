
    StoreOwnedGadgets()
    if instance_exists(oPlayerStart) {
        oPlayer.x=oPlayerStart.x
        oPlayer.y=oPlayerStart.y
    }
    oPlayer.visible=true
    oPlayer.gravity=theGravity
    KeyControls=true
    MouseControls=true
    CameraFollow(oPlayer)
    tile_layer_hide(900000)
    tile_layer_hide(899990)
    with oPlayer { if instance_exists(oGroundPavement) { AlignBackgroundsTo(oGroundPavement.bbox_top) } }
    with oPlayerStart { instance_destroy() }
    with oEditor { instance_destroy() }
    oInventory.NextMission=Editor
