Line[1]="END SCENE"
i=0
if oPlayer.ScriptFilename="ActPolice5DebriefUnseen.gpc" && global.SeenInTheRoom=true && global.SeenByMayfield=true {
    oPlayer.ScriptFilename="ActPolice5DebriefSeen.gpc"
}
var _fn = string(oPlayer.ScriptFilename);
var _sf = _fn;
if (!file_exists(_sf)) _sf = "Scripts/" + _fn;
if (!file_exists(_sf)) _sf = working_directory + "Scripts/" + _fn;
if (!file_exists(_sf)) _sf = working_directory + _fn;
if file_exists(_sf)=true {
    TextMessageFile=file_text_open_read(_sf)
    do {
        i=i+1
        Line[i]=file_text_read_string(TextMessageFile)
        Line[i]=StripSwearing(Line[i])
        file_text_readln(TextMessageFile)
    } until Line[i]="END SCENE" or i>999
    file_text_close(TextMessageFile)
}
ScriptLength=i
