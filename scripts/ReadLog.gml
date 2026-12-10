//Read file, store it in an array

global.Logging=false //will set to true if all goes well

i=0
if file_exists(global.Documents + "StatLog.gsl")=true {
    LogFile=file_text_open_read(global.Documents + "StatLog.gsl")     
    do {
        i=i+1
        global.StatLog[i]=file_text_read_string(LogFile)
        file_text_readln(LogFile)
    } until global.StatLog[i]="END" or i>999
    file_text_close(LogFile)
    if real(global.StatLog[2])=0 { global.Logging=true } //Game not complete
}

