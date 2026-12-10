NewDoor.Activate=false
           
    if Switch1!=noone { 
        if Switch1.LinkTarget=self.id { //Just making sure the switch wasn't wired to something else
            Switch1.LinkTarget=NewDoor.id
            if NewDoor.object_index=oDoor { Switch1.sprite_index=sHandScannerRed } else { Switch1.sprite_index=sHandScannerGreen }
        } 
        Switch1.Door=NewDoor.id
        NewDoor.Switch1=Switch1
    }
    
    if Switch2!=noone { 
        if Switch2.LinkTarget=self.id { //Just making sure the switch wasn't wired to something else
            Switch2.LinkTarget=NewDoor.id
            if NewDoor.object_index=oDoor { Switch2.sprite_index=sHandScannerRed } else { Switch2.sprite_index=sHandScannerGreen }
        } 
        Switch2.Door=NewDoor.id
        NewDoor.Switch2=Switch2
    }
    
    if instance_exists(LinkSource) {
        LinkSource.LinkTarget=NewDoor.id
    }
    
    NewDoor.LinkSource=LinkSource
    NewDoor.LinkTarget=LinkTarget
    
    with(Anchor) {instance_destroy()}
    
    instance_destroy()
