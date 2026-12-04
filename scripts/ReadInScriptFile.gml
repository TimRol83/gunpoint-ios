Line[1]="END SCENE"

i=0 //This gets added to before we use it

if oPlayer.ScriptFilename="ActPolice5DebriefUnseen.gpc" && global.SeenInTheRoom=true && global.SeenByMayfield=true {
    oPlayer.ScriptFilename="ActPolice5DebriefSeen.gpc" 
}

if file_exists(working_directory + "Scripts/" + string(oPlayer.ScriptFilename))=true {
    TextMessageFile=file_text_open_read(working_directory + "Scripts/" + string(oPlayer.ScriptFilename))     
    do {
        i=i+1
        Line[i]=file_text_read_string(TextMessageFile)   
        Line[i]=StripSwearing(Line[i]) //Only does so if censorship enalbed (TK) 
        file_text_readln(TextMessageFile)
    } until Line[i]="END SCENE" or i>999
    file_text_close(TextMessageFile)
}

ScriptLength=i
