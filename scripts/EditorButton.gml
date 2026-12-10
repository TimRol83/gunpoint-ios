//We create a dummy one so we can read in its properties
SampleObject=instance_create(0,-300,argument0) 

ButtonObject[i]=argument0
ButtonSprite[i]=SampleObject.sprite_index
ButtonText[i]=argument1
if SampleObject.sprite_width>SampleObject.sprite_height {
    SpriteScale[i]=IconSize/SampleObject.sprite_width
} else {
    SpriteScale[i]=IconSize/SampleObject.sprite_height
}
SpriteOffsetX[i]=(SampleObject.bbox_right+SampleObject.bbox_left)/2-SampleObject.x
SpriteOffsetY[i]=(SampleObject.bbox_bottom+SampleObject.bbox_top)/2-SampleObject.y

with SampleObject {instance_destroy()}

if ButtonObject[i]=oGunmanLeft { ButtonSprite[i]=sGunmanLeft } else 
if ButtonObject[i]=oProLeft { ButtonSprite[i]=sProLeft } else 
if ButtonObject[i]=oEnforcerLeft { ButtonSprite[i]=sEnforcerLeft } else 
if ButtonObject[i]=oCameraLeft { ButtonSprite[i]=sCameraLeft }

i=i+1

ButtonObject[i]=noone

