
        argument0.State="Dead"
        global.Kills=global.Kills+1
        global.PlayerHasKilled=true
        oRatings.Violence=oRatings.Violence+1
        if argument0.Type="Gessler" {
            global.GesslerDead=true
            oGesslerController.DealtWith=true
        }
        SomeBlood=instance_create(argument0.x,argument0.y,oBlood)
        SomeBlood.image_xscale=argument0.image_xscale
        if argument0.Witness=true {oRatings.Witnesses = oRatings.Witnesses-1}
