
ReadLog()

if global.Logging=true {
    ThisSessionTime=(current_time-real(global.StatLog[4]))
    global.StatLog[6]=real(global.StatLog[6])+ThisSessionTime
    if global.LogThisLevel=true {
        if real(global.StatLog[12])=0 { //level time so far not set
            global.StatLog[12]=current_time-real(global.StatLog[10]) //Time level was started
        } else { //level time so far - if it's set, we previously quit mid-level
            global.StatLog[12]=current_time-real(global.StatLog[4]) //Time game was last started
        }
    }
    WriteLog()
}
