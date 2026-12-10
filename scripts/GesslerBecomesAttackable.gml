    
    oGesslerController.hspeed=0
    oGesslerController.visible=false
    instance_create(oGesslerController.x,oGesslerController.y,oGessler)

                oGessler.sprite_index=sGesslerDraw
                oGessler.image_speed=0.3
                oGessler.image_index=0
    oGessler.image_xscale=oGesslerController.image_xscale
    oGessler.alarm[0]=1
    oGesslerController.alarm[3]=argument0 //Until this expires, Gessler will only shoot if you come at him
