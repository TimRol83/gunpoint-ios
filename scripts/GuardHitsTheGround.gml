        PreserveBottom()
        sprite_index=ProneSprite
        RestoreBottom()
        StopAtFirstCollision()
        if vspeed>10 or DiedOnce=true {
            sound_play(aPunch4) //Change to nastier crunch
            HeardByGuardsWithin(x,y,200)
            if Type="Gessler" { 
                Achieve("GesslerFall") 
                oGesslerController.DealtWith=true
            }
            Kill(self.id)
            DiedOnce=true
        } else if vspeed>2 {
            State="Unconscious"
            sound_play(aPunch4)
            HeardByGuardsWithin(x,y,200)
            PunchCount=5
            KnockThisGuyOut(self.id)
        } else if vspeed>=1 {
            State="Stunned"
            OutCount=60
        }
        vspeed=0
        gravity=0
        hspeed=0

