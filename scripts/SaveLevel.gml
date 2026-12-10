LevelFilename=global.Documents+"Levels\"+argument0+".lvl"

if file_exists(LevelFilename) { file_delete(LevelFilename) }

LevelFile=file_text_open_write(LevelFilename)

file_text_write_string(LevelFile,"1") //Editor version number, to detect compatibility
file_text_writeln(LevelFile)
    
i=0

for (i=0;i<TotalObjects;i=i+1) {
  if Objects[i]!=oEditor { //Skip any that say this, they were deleted
    file_text_write_string(LevelFile,string(Objects[i]))
    file_text_writeln(LevelFile)
    file_text_write_string(LevelFile,string(ObjectX[i]))
    file_text_writeln(LevelFile)
    file_text_write_string(LevelFile,string(ObjectY[i]))
    file_text_writeln(LevelFile)
  }
}

file_text_close(LevelFile)

SaveAlpha=0.3
