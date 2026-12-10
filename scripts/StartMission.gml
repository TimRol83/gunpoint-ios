MissionRoom=argument0
MissionTitle=argument1
MissionBrief=argument2

    SharedSave() //Just the abort-mission point
    SaveProgress() //If we quit mid-mission and then the version changes, load MissionInterface with our current stats next time.
    sound_play(aThunk)
    transition_kind=21
    global.MissionRoom[global.CurrentMissionIndex]=MissionRoom
    global.MissionName[global.CurrentMissionIndex]=MissionTitle
    global.MissionBrief[global.CurrentMissionIndex]=MissionBrief
    oInventory.FirstRatingsRun=true
    GoToRoom(MissionRoom)
