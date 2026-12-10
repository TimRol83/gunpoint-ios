DeleteMusicFile()
WriteMusicFile=file_text_open_write(global.MusicFile)
file_text_write_string(WriteMusicFile,string(oLoops.Music))
file_text_writeln(WriteMusicFile)
file_text_write_string(WriteMusicFile,string(global.MusicInstance))
file_text_writeln(WriteMusicFile)
file_text_write_string(WriteMusicFile,string(global.CrosslinkInstance))
//file_text_write_string(WriteMusicFile,real(global.CrosslinkInstance)) //Probably not needed, if first one matches they both will
file_text_close(WriteMusicFile)
