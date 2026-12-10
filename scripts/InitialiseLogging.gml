ReadLog()

if global.Logging=true {
    global.StatLog[4]=current_time //Time game started - we assume the PC won't be switched off befoer we shut down
    WriteLog()
}

global.LogThisLevel=false
global.LevelLogLine=0
