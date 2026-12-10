global.Logging=true //Enable logging

ReadLog() //Unless the file says we're complete, or it doesn't exist. (We need a blank template to start)
    
if global.Logging=true {

    global.LevelLogLine=argument0
    if real(global.StatLog[global.LevelLogLine])>0 {
        global.LogThisLevel=false
        exit
    } else {
        global.LogThisLevel=true
        global.StatLog[10]=current_time //Time level was started
        WriteLog()
    }
    
}
        
        
