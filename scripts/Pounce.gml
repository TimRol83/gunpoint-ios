if Opponent.Mobility=true {    
    
      if Opponent.Witness=false {
        Opponent.Witness=true
        oRatings.Witnesses=oRatings.Witnesses+1
      }
      alarm[2]=JumpAwayDelay //Reset this alarm in case it's about to expire, which would let us leap off right away
      Opponent.hspeed=0
      Opponent.vspeed=0
      hspeed=hspeed*0.8
      DesiredSpeed=0
      Deceleration=PinnedDeceleration
      sprite_index=sPlayerStruggle
      image_speed=StruggleSpeed
      Opponent.OldSprite=Opponent.sprite_index
      Opponent.sprite_index=Opponent.StruggleSprite
      Opponent.image_speed=StruggleSpeed
      
      Opponent.image_xscale=Facing*-1
      
      with Opponent {
        if place_meeting(x,y,oSolid) { //If stuck
            NearestFreeSpotHorizontal()
            NearestFreeSpotVertical()
            hspeed=0
            oPlayer.hspeed=0
        }
      }
      
      x = floor(Opponent.x)
      y = floor(Opponent.y)

      GlassBeneath=noone
      if vspeed>global.CeilingBreakSpeed {
        GlassBeneath=instance_place(x,y+2,oGlass) 
        if instance_exists(GlassBeneath) { 
            with(GlassBeneath) { GlassCeilingBreak() }
            Opponent.vspeed=vspeed            
        }
      }
      
      if GlassBeneath=noone {
          vspeed=0
          gravity=0
      }
       
      Contact="Pinned"
      
      KeyControls=false
      Opponent.State="Pinned"
      Opponent.Mobility=false
      
}
