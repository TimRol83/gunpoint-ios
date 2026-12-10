LevelFilename=global.Documents+"Levels\"+argument0+".lvl"

if file_exists(LevelFilename)=true {

    LevelFile=file_text_open_read(LevelFilename)
    
    if !file_text_eof(LevelFile) {
    
    file_text_readln(LevelFile)
    
    i=0
    
        do {

            Objects[i]=real(file_text_read_string(LevelFile))
            file_text_readln(LevelFile)
            ObjectX[i]=real(file_text_read_string(LevelFile))
            file_text_readln(LevelFile)
            ObjectY[i]=real(file_text_read_string(LevelFile))
            file_text_readln(LevelFile)
        
            ThisObject=instance_create(ObjectX[i],ObjectY[i],Objects[i])
            ThisObject.EditorIndex=i
            
            if global.Editing=false {
                GenerateZones()
            }
            
            TotalObjects=TotalObjects+1
            Objects[TotalObjects]=noone
            i=i+1
    
        } until (file_text_eof(LevelFile))
        
    }

    file_text_close(LevelFile)
    
}
    
