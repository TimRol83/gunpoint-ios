i=0
while place_meeting(x-i,y,oSolid) && abs(i)<(room_width/2) {
    i=i+1
}
if abs(i)<(room_width/2) { x=x-i }
