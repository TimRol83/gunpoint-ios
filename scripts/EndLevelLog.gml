
    if global.LogThisLevel=true {
        ReadLog()
        if global.Logging=true {    
            if real(global.StatLog[12])=0 { //level time so far not set
                TimeTakenThisSession=current_time-real(global.StatLog[10]) //Time level was started
            } else { //level time so far - if it's set, we previously quit mid-level
                TimeTakenThisSession=current_time-real(global.StatLog[4]) //Time game was last started
            }
            global.StatLog[global.LevelLogLine]=real(global.StatLog[12])+TimeTakenThisSession
            global.StatLog[global.LevelLogLine+2]=real(global.StatLog[14])
            global.StatLog[12]=0 //Time taken so far
            global.StatLog[14]=0 //Deaths
            WriteLog()
            global.LogThisLevel=false
        }
    }

