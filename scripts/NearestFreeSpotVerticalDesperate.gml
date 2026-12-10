i=0
while place_meeting(x,y+i,oSolid) && abs(i)<(room_height/2) {
    if i >=0 { i=i+1 }
    i=i*-1
}
if abs(i)<(room_height/2) { y=y+i }

