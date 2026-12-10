if file_exists(global.Documents + "StatLog.gsl") { file_delete(global.Documents + "StatLog.gsl") }

LogFile=file_text_open_write(global.Documents + "StatLog.gsl")
    
i=0
   
do {
        i=i+1
        file_text_write_string(LogFile,string(global.StatLog[i]))
        file_text_writeln(LogFile)
} until string(global.StatLog[i])="END" or i>999

file_text_close(LogFile)
