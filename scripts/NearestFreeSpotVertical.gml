i=0
while place_meeting(x,y+i,oSolid) && abs(i)<(bbox_bottom-bbox_top) {
    if i >=0 { i=i+1 }
    i=i*-1
}
if abs(i)<(bbox_bottom-bbox_top) { y=y+i }

