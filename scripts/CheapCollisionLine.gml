//Assumes width is the check object's narrowest direction
FromX=argument0
FromY=argument1
ToX=argument2
ToY=argument3
ObjectToCheck=argument4

MyWidth=ObjectToCheck.bbox_right-ObjectToCheck.bbox_left

TheDirection=point_direction(FromX,FromY,ToX,ToY)

TheDistance=point_distance(FromX,FromY,ToX,ToY)

FirstThingHit=noone
Extent=MyWidth

OldSprite=sprite_index
sprite_index=sPointSprite

do {
    FromX=FromX+lengthdir_x(MyWidth,TheDirection)
    FromY=FromY+lengthdir_y(MyWidth,TheDirection)
    FirstThingHit=instance_place(FromX,FromY,ObjectToCheck)
    if FirstThingHit=self.id {FirstThingHit=noone} //Not me, you idiot!
    Extent=Extent+MyWidth //Remember how far we've come
} until Extent>TheDistance or FirstThingHit!=noone


sprite_index=OldSprite

return FirstThingHit

//lengthdir_x(len,dir) Returns the horizontal x-component of the vector determined by the indicated length and direction.
//lengthdir_y(len,dir) Returns the vertical y-component of the vector determined by the indicated length and direction.

