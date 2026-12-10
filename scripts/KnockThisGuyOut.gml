if instance_exists(oRatings) && instance_exists(argument0) { //Just in case
    
        oRatings.Violence=oRatings.Violence+oRatings.KnockoutViolence //So that 19 knocksouts is less violent than 1 kill.
        global.Knockouts=global.Knockouts+1 
        
        if argument0.Type="Gessler" {
            oGesslerController.DealtWith=true
        }
    
}
OpponentProne=instance_create(argument0.x,argument0.y,argument0.ProneObject)  
OpponentProne.image_xscale=argument0.image_xscale
OpponentProne.sprite_index=argument0.ProneSprite
OpponentProne.image_index=argument0.image_number-1
OpponentProne.image_speed=0
with argument0 { instance_destroy() }
