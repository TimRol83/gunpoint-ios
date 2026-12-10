
if visible=true 
&& AcceptX1 < mouse_x 
&& mouse_x < AcceptX2
&& AcceptY1 < mouse_y 
&& mouse_y < AcceptY2 {
    InGameBrief=argument0
    global.Pay=Pay
    global.CurrentMissionIndex=global.MissionsComplete //Where to store all the ratings data
    StartMission(MissionRoom,MissionTitle,InGameBrief)
}

