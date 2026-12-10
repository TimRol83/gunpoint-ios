CensorText=argument0
if global.Censorship=true {
    CensorText=string_replace_all(CensorText,"fuck","f\#\#\#")
    CensorText=string_replace_all(CensorText,"Fuck","F\#\#\#")
    CensorText=string_replace_all(CensorText,"shit","s\#\#\#")
    CensorText=string_replace_all(CensorText,"Shit","S\#\#\#")
}
return CensorText
