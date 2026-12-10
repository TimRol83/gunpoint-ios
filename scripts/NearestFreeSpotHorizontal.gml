i=0
while place_meeting(x+i,y,oSolid) && abs(i)<(bbox_right-bbox_left) {
    if i >=0 { i=i+1 }
    i=i*-1
}
if abs(i)<(bbox_right-bbox_left) { x=x+i } //If not, we quit the loop when i got too big, there's still a collision, so we stay at original co-ords
