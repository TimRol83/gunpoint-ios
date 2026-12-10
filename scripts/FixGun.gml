
        LinkTarget=NullTarget
        
        if instance_exists(LinkSource) {
            LinkSource.LinkTarget=noone //Used to be NullTarget, forgot why that's useful and it caused crashes
        }
        
        Owner.hspeed=0
        if Owner.alarm[10]>0 { //We misfired
            Owner.sprite_index=Owner.GunMisfireSprite
        } else { //We tried to fire but couldn't.
            Owner.sprite_index=Owner.GunResetSprite
        }
        Owner.image_speed=0.2
        Owner.image_index=0
        Owner.alarm[0]=Owner.image_number/Owner.image_speed //Wait till anim is finished
        Owner.alarm[10]=Owner.alarm[0] //Don't fire at least until we're ready
            
        Owner.State="Fixing Gun"
        
