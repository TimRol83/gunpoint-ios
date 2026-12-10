oOne=argument0
oTwo=argument1

if !instance_exists(oOne) or !instance_exists(oTwo) {
    return false
    exit
}

Margin=argument2
Result=false

 if oOne.bbox_right > oTwo.bbox_left-Margin and oOne.bbox_left < oTwo.bbox_right+Margin
and oOne.bbox_bottom > oTwo.bbox_top-Margin and oOne.bbox_top < oTwo.bbox_bottom+Margin {
    Result=true
}

return Result
