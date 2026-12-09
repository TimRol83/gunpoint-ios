Line[1]="END SCENE"

i=0 //This gets added to before we use it

if oPlayer.ScriptFilename="ActPolice5DebriefUnseen.gpc" && global.SeenInTheRoom=true && global.SeenByMayfield=true {
    oPlayer.ScriptFilename="ActPolice5DebriefSeen.gpc" 
}

var _fn; _fn = oPlayer.ScriptFilename;
if !file_exists(_fn) && file_exists("games/" + _fn) { _fn = "games/" + _fn; }
if !file_exists(_fn) && file_exists(working_directory + "games/" + _fn) { _fn = working_directory + "games/" + _fn; }
if !file_exists(_fn) && file_exists(working_directory + _fn) { _fn = working_directory + _fn; }
if file_exists(_fn)=true {
    TextMessageFile=file_text_open_read(_fn)     
    do {
        i=i+1
        Line[i]=file_text_read_string(TextMessageFile)   
        Line[i]=StripSwearing(Line[i]) //Only does so if censorship enalbed (TK) 
        file_text_readln(TextMessageFile)
    } until Line[i]="END SCENE" or i>999
    file_text_close(TextMessageFile)
}

ScriptLength=i
