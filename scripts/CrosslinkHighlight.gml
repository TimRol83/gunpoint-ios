if global.CrosslinkHighlightEnabled=true && global.Editing=false {

ConnectColour=c_white
DetectCircuit()
MyFirstCircuit=FirstCircuitAvailable(self.id)

if instance_exists(LinkTarget) && LinkTarget!=NullTarget {
    if !instance_exists((variable_instance_exists(LinkTarget, \"LinkSource\") ? LinkTarget.LinkSource : noone)) or (variable_instance_exists(LinkTarget, \"LinkSource\") ? LinkTarget.LinkSource : noone)=NullTarget { (variable_instance_exists(LinkTarget, \"LinkSource\") ? LinkTarget.LinkSource : noone)=self.id }
}
        
if oInventory.Selection=2 {
        
    if depth!=-3000 {
        OldDepth = depth //We've only just switched
        depth=-3000
    }
    
    global.NearestDevice=instance_nearest(mouse_x,mouse_y,oElectronics)
    
    //Tooltip connecting text
    if mouse_check_button(mb_left) && instance_exists(global.CurrentSource) {
        if global.NearestDevice=Anchor {
            if AnyOfMyCircuitsMatch(global.CurrentSource) { //Account for transfuser here
                oTutorial.TextColour=MyFirstCircuit.Colour
                if global.CurrentSource!=self.id {
                    ImportantTutorial(global.CurrentSource.ConnectFromText+" "+Name,60,90)
                } else {
                    ImportantTutorial(ConnectFromText+" nothing",60,90)
                }
            }
        } else {
            if global.CurrentSource=self.id && oTutorial.TextColour=c_white { //I'm the source, and nothing's the target
                oTutorial.TextColour=MyFirstCircuit.Colour
                ImportantTutorial(ConnectFromText+"...",60,2) 
            }
        }
    } else { //Not dragging a connection
        if global.NearestDevice=Anchor && CloseToMouse(Anchor) {
                oTutorial.TextColour=MyFirstCircuit.Colour
                if object_index=oDoorOpen or object_index=oDoorOpenRooke or object_index=oDoorOpenIntex or object_index=oDoorOpenLab {
                    if DeviceExists(LinkSource) {
                        ImportantTutorial("This door will open when "+LinkSource.Name+" is activated.",60,90)
                    } else {
                        ImportantTutorial("This door has no incoming connection, so nothing will open it.",60,90)
                    }
                } else {
                    if DeviceExists(LinkTarget) { //We're connected to something
                        ImportantTutorial(ConnectFromText+" "+LinkTarget.Name,60,90)
                    } else {
                        ImportantTutorial(ConnectFromText+" nothing",60,90)
                    }
                }
        }
    
    }
    
    ConnectAlpha=0
    DisplayAlpha=0.5
    DisplayColour=c_black
    
    
    //slowdown is to about 50 if exit here
    
    j=0
    for (i=0;i<5;i=i+1) { //If any of my circuits are being highlighted or are scanned
      //Consider moving all this to the InitialiseElectronics script
      if Circuit[i]=true {
        MyCircuit[j]=i 
        j=j+1
        if instance_exists(global.TheCircuits[i]) {
            if global.TheCircuits[i].Scanned=true or global.TheCircuits[i].MouseOver=true {
                ConnectAlpha=1
                DisplayAlpha=1
                DisplayColour=c_white
            }
        }
      }
      
    }
    MyCircuit[j]=-1
    
    if mouse_check_button_pressed(mb_left)  { //Rare, so check this first
        if global.NearestDevice=Anchor { //Only true for one, so check this first too
            if AnyOfMyCircuitsScanned(self.id) && (object_index!=oGunLink or global.Longshot=true) {
                //I'm being clicked on and I'm a thing we're allowed to link from
                global.CurrentSource=self.id
                sound_loop(aCrosslinking)
            }
        }
    }
    
    if mouse_check_button_released(mb_left) && global.NearestDevice=Anchor && instance_exists(global.CurrentSource) { //I'm being linked to
        if AnyOfMyCircuitsMatch(global.CurrentSource) { //We're on the same circuit
            if global.CurrentSource=self.id { //I'm the target and the source? Unlink
                global.UndoSource=global.CurrentSource
                global.UndoTarget=global.(variable_instance_exists(CurrentSource, \"LinkTarget\") ? CurrentSource.LinkTarget : noone)
                global.PowerRefund=0
                if DeviceExists(LinkTarget) {
                    (variable_instance_exists(LinkTarget, \"LinkSource\") ? LinkTarget.LinkSource : noone)=(variable_instance_exists(LinkTarget, \"NullTarget\") ? LinkTarget.NullTarget : noone) //Tell the thing I was connected to that it no longer has a connection
                }
                LinkTarget=NullTarget
                sound_play(aSnip)
            } else if (object_index!=oGunLink and global.CurrentSource.object_index!=oGunLink) or (global.Power>=global.LongshotCost && global.Longshot=true) {
                //Woo, something's been linked to me!
                global.UndoSource=global.CurrentSource
                global.UndoTarget=global.(variable_instance_exists(CurrentSource, \"LinkTarget\") ? CurrentSource.LinkTarget : noone)
                global.PowerRefund=0
                //Tell the thing it was connected to that it no longer has a connection
                if DeviceExists(global.(variable_instance_exists(CurrentSource, \"LinkTarget\") ? CurrentSource.LinkTarget : noone)) {
                    global.(variable_instance_exists(CurrentSource, \"LinkTarget\") ? CurrentSource.LinkTarget : noone).LinkSource=global.(variable_instance_exists(CurrentSource, \"LinkTarget\") ? CurrentSource.LinkTarget : noone).NullTarget
                }
                global.(variable_instance_exists(CurrentSource, \"LinkTarget\") ? CurrentSource.LinkTarget : noone)=self.id
                LinkSource=global.CurrentSource
                sound_play(aCrosslinkConnect)
                    if object_index=oGunLink or global.CurrentSource.object_index=oGunLink { 
                        global.Power=global.Power-global.LongshotCost 
                        global.PowerRefund=global.PowerRefund+global.LongshotCost
                        ImportantTutorial("You can press U to undo the last connection, and its cost.",300,3)
                    }
            }
        } else if AnyOfMyCircuitsScanned(self.id) { //We're not on the same circuit but player has access to mine
            if global.Transfuser>0 && global.Power>=global.TransfuserCost && DeviceIsTransfusable(self.id) && DeviceIsTransfusable(global.CurrentSource) {
                if (object_index!=oGunLink and global.CurrentSource.object_index!=oGunLink) or (global.Power>=(global.TransfuserCost+global.LongshotCost) && global.Longshot=true) { //Need two spare power to do this if it's a transfuse and a Longshot
                    ///Hurray, something's been linked to me! And it's a transfuse!
                    global.UndoSource=global.CurrentSource
                    global.UndoTarget=global.(variable_instance_exists(CurrentSource, \"LinkTarget\") ? CurrentSource.LinkTarget : noone)
                    global.PowerRefund=0
                    global.(variable_instance_exists(CurrentSource, \"LinkTarget\") ? CurrentSource.LinkTarget : noone)=self.id
                    LinkSource=global.CurrentSource
                    sound_play(aCrosslinkConnect)
                    global.Power=global.Power-global.TransfuserCost
                    global.PowerRefund=global.TransfuserCost
                    ImportantTutorial("You can press U to undo the last connection, and its cost.",300,3)
                    if object_index=oGunLink or global.CurrentSource.object_index=oGunLink { 
                        global.Power=global.Power-global.LongshotCost 
                        global.PowerRefund=global.PowerRefund+global.LongshotCost
                    }
                }
                
            }
        }
        global.CurrentSource=noone
        sound_stop(aCrosslinking)
    }
    
    //slowdown is to about 35 fps if exit here
    
    /*if  mouse_check_button(mb_left) {
        if AnyOfMyCircuitsMatch(global.CurrentSource) {
            ConnectAlpha=1
            DisplayAlpha=1
            DisplayColour=c_white
        } else {
            ConnectAlpha=0.3
            DisplayAlpha=0.3
            DisplayColour=c_white
        }
    }*/
    
    if global.CurrentSource=self.id && mouse_check_button(mb_left) { //I'm where the line is coming from and the button's still being held
        //LinkTarget=noone
        draw_set_alpha(0.5)
        draw_line_width_color(x,y,mouse_x,mouse_y,2,c_white,c_white)
        
    } else if DeviceExists(LinkTarget) { //My current connection - 'else' because I shouldn't draw it if I'm being rewired. NullTarget is what we set it to to show no connection
        
            TempDepth=depth
            depth=-6000
            
            
            if AnyOfMyCircuitsMatch(LinkTarget)=false { //We're on different circuits but connected - Transfused
                TargetCircuit=FirstCircuitAvailable(LinkTarget)
                draw_sprite_ext(MyFirstCircuit.FadeOut,oCircuitBoxRed.ImageIndex,x,y,point_distance(x,y,LinkTarget.x,LinkTarget.y)/256,1,point_direction(x,y,LinkTarget.x,LinkTarget.y),c_white,1)
                draw_sprite_ext(TargetCircuit.FadeIn,oCircuitBoxRed.ImageIndex,x,y,point_distance(x,y,LinkTarget.x,LinkTarget.y)/256,1,point_direction(x,y,LinkTarget.x,LinkTarget.y),DisplayColour,1)                
            } else { //We have a circuit in common
               CommonCircuit=FirstCircuitInCommon(LinkTarget) 
               draw_sprite_ext(CommonCircuit.Wire,oCircuitBoxRed.ImageIndex,x,y,point_distance(x,y,LinkTarget.x,LinkTarget.y)/256,1,point_direction(x,y,LinkTarget.x,LinkTarget.y),DisplayColour,1)
            }
            depth=TempDepth
        
    }
    
    if (global.NearestDevice=Anchor && CloseToMouse(Anchor)) or global.ColourBlind=true {
        
        /*if MyCircuit[1]!=-1 { //I have a second circuit
            draw_sprite_ext(sNodeBigger,MyCircuit[1],x,y,1,1,0,c_white,1)
            draw_sprite_ext(sNode,MyCircuit[0],x,y,1,1,0,c_white,1)
        } else {*/
            Anchor.visible=true
        //}
    } else {
        Anchor.visible=false
    }

   if MyCircuit[1]!=-1 {
    
    c=oCircuitBoxRed.alarm[0]
    ShowFirst=oCircuitBoxRed.DisplayTime
    ChangeFirst=ShowFirst+oCircuitBoxRed.ChangeTime
    ShowSecond=ChangeFirst+ShowFirst
    ChangeSecond=ChangeFirst*2
    
    if c<ShowFirst {
        draw_sprite_ext(argument0,MyCircuit[0],x,y,image_xscale,image_yscale,Rotation,DisplayColour,1)
        if Anchor.visible=true { draw_sprite_ext(sNode,MyCircuit[0],x,y,1,1,0,c_white,1) }
    } else if c<ChangeFirst {
        SecondAlpha=(c-ShowFirst)/oCircuitBoxRed.ChangeTime
        draw_sprite_ext(argument0,MyCircuit[0],x,y,image_xscale,image_yscale,Rotation,DisplayColour,1-SecondAlpha)
        draw_sprite_ext(argument0,MyCircuit[1],x,y,image_xscale,image_yscale,Rotation,DisplayColour,SecondAlpha)
        if Anchor.visible=true { draw_sprite_ext(sNode,MyCircuit[0],x,y,1,1,0,c_white,1-SecondAlpha) }
        if Anchor.visible=true { draw_sprite_ext(sNode,MyCircuit[1],x,y,1,1,0,c_white,SecondAlpha) }
    } else if c<ShowSecond {
        draw_sprite_ext(argument0,MyCircuit[1],x,y,image_xscale,image_yscale,Rotation,DisplayColour,1)
        if Anchor.visible=true { draw_sprite_ext(sNode,MyCircuit[1],x,y,1,1,0,c_white,1) }
    } else {
        SecondAlpha=(c-ShowSecond)/oCircuitBoxRed.ChangeTime
        draw_sprite_ext(argument0,MyCircuit[1],x,y,image_xscale,image_yscale,Rotation,DisplayColour,1-SecondAlpha)
        draw_sprite_ext(argument0,MyCircuit[0],x,y,image_xscale,image_yscale,Rotation,DisplayColour,SecondAlpha)
        if Anchor.visible=true { draw_sprite_ext(sNode,MyCircuit[1],x,y,1,1,0,c_white,1-SecondAlpha) }
        if Anchor.visible=true { draw_sprite_ext(sNode,MyCircuit[0],x,y,1,1,0,c_white,SecondAlpha) }
    }
    
    Anchor.visible=false //Don't actually show the anchor, since we've handled it.
    
  } else {
        draw_sprite_ext(argument0,MyCircuit[0],x,y,image_xscale,image_yscale,Rotation,DisplayColour,1)
  }
  
    


    
} else { //Not in crosslink mode
    depth=OldDepth
    draw_sprite(sprite_index,image_index,x,y)
    Anchor.visible=false
}


if Activate=true {
    if global.UndoSource=self.id or global.UndoTarget=self.id {
        global.UndoSource=noone
        global.UndoTarget=noone
        global.PowerRefund=0
    }
    alarm[9]=5
    Tolerance=Tolerance-1
}

if Tolerance<1 {
                LinkTarget=NullTarget
                LinkSource=NullTarget
                sound_play(aSnip)
                Tolerance=5
                Achieve("CrosslinkLoop")
}
}    
if global.Editing=true {
    draw_sprite(sprite_index,image_index,x,y)
}
