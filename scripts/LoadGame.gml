if global.Logging=true {
    if global.LogThisLevel=true {
        ReadLog()
        global.StatLog[14]=real(global.StatLog[14])+1
        WriteLog()
    }
}

game_load(argument0)
