
        oInventory.ClickedSomething=true
        sound_stop_all()
        sound_play(aBlip)
        oShopItem.visible=false
        oMission.visible=false
        oUpgradeItem.visible=false
        oCredits.visible=false
        oPreviousMissions.visible=false
        if instance_exists(oRatings) { with (oRatings) {instance_destroy()} }
        SaveProgress() //Steamcloud friendly, patch-safe
