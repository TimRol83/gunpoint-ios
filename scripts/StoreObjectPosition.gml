//Whatever object type we're currently placing, remember its position

if CursorObject.object_index=oBossDesk or CursorObject.object_index=oLaptop { Achieve("CustomMission") }

Objects[argument0]=CursorObject.object_index
ObjectX[argument0]=CursorObject.x
ObjectY[argument0]=CursorObject.y

//We're no longer dragging anything
CursorObject=noone

