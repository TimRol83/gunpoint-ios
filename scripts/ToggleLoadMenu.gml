
    if !instance_exists(oGuidanceLoadMenu) {
        instance_create(x,y,oGuidanceLoadMenu)   
        oTutorial.Priority=20
        oTutorial.Text="" 
    } else if global.Dead=false {
        with (oGuidanceLoadMenu) { instance_destroy() }
        oTutorial.Priority=0
    }
