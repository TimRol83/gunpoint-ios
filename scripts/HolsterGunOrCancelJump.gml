if global.Dead {exit}

if oInventory.Selection=3 { //Holster Gun
    SwitchToGloves()
} else if mouse_check_button(mb_left) {
    CancelThisJump()            
}
