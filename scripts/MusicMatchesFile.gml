Result=false

if file_exists(global.MusicFile) && global.MusicInstance>0 { //If it's 0, nothing is playing so we defo wanna reboot
    ReadingMusicFile=file_text_open_read(global.MusicFile)
    SavedMusicInstance=real(file_text_read_string(ReadingMusicFile))
    if oLoops.Music=SavedMusicInstance { Result=true }
    file_text_readln(ReadingMusicFile)
    global.SavedMusicInstance=real(file_text_read_string(ReadingMusicFile))
    file_text_readln(ReadingMusicFile)
    global.SavedCrosslinkInstance=real(file_text_read_string(ReadingMusicFile))
    file_text_close(ReadingMusicFile)
}

return Result
