if global.Dead {exit}

if oInventory.Selection=3 { //Holster Gun
    SwitchToGloves()
} else if gp_lmb() {
    CancelThisJump()            
}
