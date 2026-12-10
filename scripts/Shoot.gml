ShootX=argument0
ShootY=argument1

if alarm[10]<1 {
    
    sprite_index=ShootingSprite
    image_index=1
    image_speed=0.2
    
    sound_play(aPistolShot)

    TargetDirection=point_direction(x,y,ShootX,ShootY)

    ShotWall=collision_line(x,y,ShootX,ShootY,oBlock,true,true) //If it hit a wall, remember the first
    if instance_exists(ShotWall) { //We did hit a wall
        FreeRange=point_distance(x,y,ShotWall.x,ShotWall.y)-ShotWall.sprite_width-ShotWall.sprite_height //Subtract both to be extra sure we pick a distance it doesn't touch that object at
        TestX=lengthdir_x(1,TargetDirection) //Unit length horizontally
        TestY=lengthdir_y(1,TargetDirection) //Unit length vertically
        i=0        
        do {i=i+1} until collision_point(x+TestX*i,y+TestY*i,oBlock,true,true) or i>sqrt(room_height*room_height+room_width*room_width)//Optimise this with a binary search
        ShootX=x+TestX*i
        ShootY=y+TestY*i
    }
    
    ShotVictim=collision_line(x,y,ShootX,ShootY,oPerson,true,true) //See if we hit a guy between here and that wall, and remember the first.
    if instance_exists(ShotVictim) {
      if ShotVictim.object_index=oPlayer {
        ShootX=ShotVictim.x
        ShootY=ShotVictim.y
        PlayerShot()
      } else {
        OpponentCorpse=instance_create(ShotVictim.x,ShotVictim.y,ShotVictim.Corpse)  
        OpponentCorpse.image_xscale=ShotVictim.image_xscale 
        if image_xscale=1 { //He's on our right
            if ShotVictim.image_xscale=1 { //He's facing right
                if ShootY<ShotVictim.y { OpponentCorpse.sprite_index=OpponentCorpse.DeadDown }//Headshot from the left
                else { OpponentCorpse.sprite_index=OpponentCorpse.DeadDown }
            } else { //He's facing left
                if ShootY<ShotVictim.y { OpponentCorpse.sprite_index=OpponentCorpse.DeadUp }//Headshot from the left
                else { OpponentCorpse.sprite_index=OpponentCorpse.DeadUp }
            }   
        } else { //He's on our left
            if ShotVictim.image_xscale=1 { //He's facing left
                if ShootY<ShotVictim.y { OpponentCorpse.sprite_index=OpponentCorpse.DeadUp }//Headshot from the left
                else { OpponentCorpse.sprite_index=OpponentCorpse.DeadUp }
            } else { //He's facing right
                if ShootY<ShotVictim.y { OpponentCorpse.sprite_index=OpponentCorpse.DeadDown }//Headshot from the left
                else { OpponentCorpse.sprite_index=OpponentCorpse.DeadDown }
            }   
            
        }
        ShootX=ShotVictim.x
        ShootY=ShotVictim.y
        Kill(ShotVictim)
        with ShotVictim { instance_destroy() }
        if AccidentalShot=true { Achieve("Longshot") }
      }
        
    } //ShootX and ShootY will be preserved if we didn't shoot a guy
    
    ShotCommentator=collision_line(x,y,ShootX,ShootY,oCommentaryPerson,true,true) //Did we shoot a commentary guy
    if instance_exists(ShotCommentator) { 
        if ShotCommentator.visible=true { ShotCommentator.sprite_index=ShotCommentator.ProneSprite }
    }
    
    ShotGlass=collision_line(x,y,ShootX,ShootY,oWindow,true,true) //Did we hit a goddamn window?
    while instance_exists(ShotGlass) { //Keep breaking glass till we broke all the goddamn glass
        with ShotGlass {GlassBreak()}
        ShotGlass=collision_line(x,y,ShootX,ShootY,oWindow,true,true) 
    }
    
    alarm[10]=60
   
  }
